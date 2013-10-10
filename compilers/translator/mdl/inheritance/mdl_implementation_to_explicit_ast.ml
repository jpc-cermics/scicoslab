(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

(* From deep syntax to completely explicit inherited tree:
   - defaults sections are incorporated into values,
   - no more default sections in the resulting trees: all fields are explicit
     and checked with respect to various type or range constraints.
*)

open Mdl_deep_ast;;
open Mdl_basics_explicit_ast;;
open Mdl_basics_to_explicit_ast;;
open Mdl_interface_explicit_ast;;
open Mdl_implementation_explicit_ast;;

let explicit_error s =
  Say.fatal_error (Printf.sprintf "explicit phase %s" s)
;;

type model_body_kind =
  | Model
  | Library
;;

let configuration_font_default =
  Mdl_ast_to_deep_ast.deep_font (Configuration.get_default_font ())
;;

let explicit_orientation = function
  | Orientation_right -> false, 0
  | Orientation_left -> true, 0
  | Orientation_up -> false, 270
  | Orientation_down -> true, 270
;;

let explicit_font_of_full_deep_font = function
  | {
      deep_font_name = Some fn;
      deep_font_angle = Some fa;
      deep_font_size = Some fs;
      deep_font_weight = Some fw;
    } ->
    {
      explicit_font_name = fn;
      explicit_font_angle = fa;
      explicit_font_size = fs;
      explicit_font_weight = fw;
    }
  | _ -> explicit_error "explicit_font: incomplete deep font specification"
;;

let bool_of_deep_value = function
  | Mdl_deep_ast.Deep_bool bool -> bool
  | Mdl_deep_ast.Deep_string "on" -> true
  | Mdl_deep_ast.Deep_string "off" -> false
  | Mdl_deep_ast.Deep_float s
  | Mdl_deep_ast.Deep_int s
  | Mdl_deep_ast.Deep_string s -> explicit_error (Printf.sprintf "%S is not a boolean" s)
  | Mdl_deep_ast.Deep_ident _
  | Mdl_deep_ast.Deep_bindings _
  | Mdl_deep_ast.Deep_vector _
  | Mdl_deep_ast.Deep_matrix _ ->
    explicit_error "Waiting for a boolean but found a complex value"
;;

(* Given a deep font with partial font information, modify it with the
  specified default font to get a fully qualified font. *)
let inherit_default_in_deep_font =

  let add_name dfn = function
    | None -> dfn
    | Some _ as fn_name ->
      { dfn with Mdl_deep_ast.deep_font_name = fn_name; }
  and add_angle dfn = function
    | None -> dfn
    | Some _ as fn_angle ->
      { dfn with Mdl_deep_ast.deep_font_angle = fn_angle; }
  and add_size dfn = function
    | None -> dfn
    | Some _ as fn_sz ->
      { dfn with Mdl_deep_ast.deep_font_size = fn_sz; }
  and add_weight dfn = function
    | None -> dfn
    | Some _ as fn_wt ->
      { dfn with Mdl_deep_ast.deep_font_weight = fn_wt; } in

  fun default_deep_font deep_font ->

    add_weight
      (add_size
        (add_angle
          (add_name default_deep_font deep_font.deep_font_name)
          deep_font.deep_font_angle)
        deep_font.deep_font_size)
      deep_font.deep_font_weight
;;

let inherit_default_option_in_deep_font_option font_default_opt font_opt =
  let deep_font =
    match font_opt, font_default_opt with
    | None, None -> configuration_font_default
    | None, Some font_default -> font_default
    | Some deep_font, None -> deep_font
    | Some deep_font, Some font_default ->
      inherit_default_in_deep_font font_default deep_font in
  inherit_default_in_deep_font configuration_font_default deep_font
;;

let explicit_font_of_deep_font font_default_opt font_opt =
  explicit_font_of_full_deep_font
    (inherit_default_option_in_deep_font_option font_default_opt font_opt)
;;

(* The properties that a block must have. This type is not exported outside
  this implementation file. *)
type intrinsic_properties = {
  id_background_color : explicit_color option;
  id_drop_shadow : bool option;
  id_foreground_color : explicit_color option;
  id_font : deep_font option;
  id_mirror : explicit_mirror option;
  id_name_placement : explicit_placement option;
  id_orientation : explicit_orientation option;
  id_ports : explicit_port list option;
  id_ports_description : explicit_ports_description option;
  id_position : explicit_position option;
  id_rotation : explicit_rotation option;
  id_show_name : bool option;
  id_sid : explicit_sid option;
  id_state : explicit_state option;
  id_tag : explicit_tag option;
  id_zorder : explicit_zorder option;
}

and explicit_orientation = explicit_mirror * explicit_rotation
;;

(*
   The function computes the record of intrinsic properties for a
   block, the defaults of which are given in the list
   deep_block_properties (a deep binding list).
   The rest of the deep bindings for the block (the non intrinsic
   ones that are flagged as Dbd_binding elements in the list
   deep_block_properties) are entered in the table
   explicit_block_specific_binding_table.

   Also takes care of the special case of the orientation property which may
   be given with a simple binding with the special bound ident ``Orientation''.
*)
let separate_deep_block_properties deep_block_items =

  let mark_id, is_id_marked =
    let ids = Hashtbl.create (Configuration.get_mean_block_bindings ()) in
    (fun id -> Hashtbl.add ids id ()), Hashtbl.mem ids in

  let rec loop got bds = function
    | [] -> got, bds
    | deep_block_item :: deep_block_items ->
      match deep_block_item with
      | Deep_block_position deep_position ->
        if got.id_position = None then
        loop {
          got with
          id_position = Some deep_position;
        } bds deep_block_items else
        explicit_error "Duplicated block position specification"

      | Deep_block_sid sid ->
        if got.id_sid = None then
        loop {
          got with
          id_sid = Some sid;
        } bds deep_block_items else
        explicit_error "Duplicated block sid specification"

      | Deep_block_state deep_value ->
        if got.id_state = None then
        loop {
          got with
          id_state = Some deep_value;
        } bds deep_block_items else
        explicit_error "Duplicated state specification"

      | Deep_block_tag deep_value ->
        if got.id_tag = None then
        loop {
          got with
          id_tag = Some deep_value;
        } bds deep_block_items else
        explicit_error "Duplicated tag specification"

(*      | Deep_block_binding { Binding.bound_ident = id; bound_value = taau; }
           when id = Mdl_ast_functions.treat_as_atomic_unit_ident ->
        (* FIXME: should verify uniqueness of binding! *)
        (* Treat_as_atomic_unit_ident property is treated as an optional
           block binding. *)
        let taau =
           bool_of_deep_value
             "wrong treat_as_atomic_unit_ident value specification"
             taau in
        loop {
          got with
          id_treat_as_atomic_unit = Some taau;
        } bds deep_block_items
*)
      | Deep_block_binding ({
        Binding.bound_ident = id;
        _;
      } as deep_binding) ->
        if is_id_marked id then
          explicit_error (Printf.sprintf
            "Duplicated block binding specification (%S)" id) else
          mark_id id;
        loop got (deep_binding :: bds) deep_block_items

      | Deep_block_graphical_default deep_block_graphical_default ->

        (match deep_block_graphical_default with

         | Deep_block_mirror bool ->
           if got.id_mirror = None then
           loop {
             got with
             id_mirror = Some bool;
           } bds deep_block_items else
           explicit_error "Duplicated block mirror specification"

         | Deep_block_name_placement deep_placement ->
           if got.id_name_placement = None then
           loop {
             got with
             id_name_placement = Some deep_placement;
           } bds deep_block_items else
           explicit_error "Duplicated name placement specification"

         | Deep_block_orientation deep_orientation ->
           if got.id_orientation = None then
           loop {
             got with
             id_orientation =
               Some (explicit_orientation deep_orientation);
           } bds deep_block_items else
           explicit_error "Duplicated block orientation specification"

         | Deep_block_rotation natural ->
           if got.id_rotation = None then
           loop {
             got with
             id_rotation = Some natural;
           } bds deep_block_items else
           explicit_error "Duplicated block rotation specification"

         | Deep_block_show_name b ->
           if got.id_show_name = None then
           loop {
             got with
             id_show_name = Some b;
           } bds deep_block_items else
           explicit_error "Duplicated show name specification"

         | Deep_block_font_and_color deep_font_and_color ->
           (match deep_font_and_color with

            | Deep_background deep_color ->
              if got.id_background_color = None then
              loop {
                got with
                id_background_color = Some deep_color;
              } bds deep_block_items else
              explicit_error "Duplicated block background color specification"

            | Deep_drop_shadow b ->
              if got.id_drop_shadow = None then
              loop {
                got with
                id_drop_shadow = Some b;
              } bds deep_block_items else
              explicit_error "Duplicated block drop shadow specification"

            | Deep_foreground deep_color ->
              if got.id_foreground_color = None then
              loop {
                got with
                id_foreground_color = Some deep_color;
              } bds deep_block_items else
              explicit_error "Duplicated block foreground color specification"

            | Deep_font deep_font ->
              if got.id_font = None then
              loop {
                got with
                id_font = Some deep_font;
              } bds deep_block_items else
              explicit_error "Duplicated block font specification"
           )

         | Deep_block_zorder z ->
           if got.id_zorder = None then
           loop {
             got with
             id_zorder = Some z;
           } bds deep_block_items else
           explicit_error "Duplicated zorder specification"

(*
         | Deep_block_treat_as_atomic_unit b ->
           (match got.id_treat_as_atomic_unit with
            | None ->
              loop {
                got with
                id_treat_as_atomic_unit = b;
              } bds deep_block_items
            | Some _ ->
              Say.warning "Duplicated 'treat as atomic unit' specification";
              loop got bds deep_block_items)
*)
         | Deep_block_ports deep_port_bodies ->
           if got.id_ports = None then
           loop {
             got with
             id_ports = Some deep_port_bodies;
           } bds deep_block_items else
           explicit_error "Duplicated ports specification"

         | Deep_block_ports_description ports_desc ->
           if got.id_ports_description = None then
           loop {
             got with
             id_ports_description = Some ports_desc;
           } bds deep_block_items else
           explicit_error "Duplicated block ports specification"

        ) in

  loop {
    id_background_color = None;
    id_foreground_color = None;
    id_drop_shadow = None;
    id_name_placement = None;
    id_show_name = None;
(*    id_treat_as_atomic_unit = None;*)
    id_position = None;
    id_rotation = None;
    id_sid = None;
    id_mirror = None;
    id_orientation = None;
    id_ports = None;
    id_ports_description = None;
    id_font = None;
    id_state = None;
    id_tag = None;
    id_zorder = None;
  } [] deep_block_items

(** Separate the bindings of the block into items that are not block
    parameters (returned as explicit fields of an [intrinsic_properties]
    record) from those that may be parameters (recorded in a list of
    bindings).
    Also verify unique specification of non block parameters specifications. *)
;;

let binding_table_of_list bds =
  let tbl = Hashtbl.create 73 in
  let enter_binding bd =
    let { Binding.bound_ident = id; bound_value = _; } = bd in
    if Hashtbl.mem tbl id then
      Say.warning
        (Printf.sprintf
           "binding_table_of_list: duplicate binding for identifier %s" id);
    Hashtbl.add tbl id bd in

  List.iter enter_binding bds;
  tbl
;;

let explicit_block_type deep_block =
  match deep_block with
  | Deep_block_reference deep_block_reference ->
    let ty = deep_block_reference.deep_block_ref_source_type in
    Explicit_block_source_type ty
  | Deep_block_regular deep_block_regular ->
    let ty = deep_block_regular.deep_block_reg_type in
    Explicit_block_type ty
;;

let inherit_deep_bindings
    deep_model_defaults deep_block_type deep_bindings =

  let model_block_parameter_defaults = deep_model_defaults.deep_model_block_parameter_defaults in
  let block_parameter_defaults =
    try
      List.find (fun bpd -> bpd.deep_block_type = deep_block_type) model_block_parameter_defaults
    with
    | Not_found ->
      Say.warning (
        Printf.sprintf "defaults for block type %s was not found in model"
          (Mdl_block_types_print.string_of_block_type deep_block_type));
      Mdl_ast_to_deep_ast.default_deep_block_parameter_defaults
        deep_block_type in

  let deep_parameter_defaults_table =
    binding_table_of_list block_parameter_defaults.deep_parameter_defaults in

(*  prerr_endline (Printf.sprintf "\nDeep_defaults_table.\n");

  Hashtbl.iter
    (fun id _bd ->
  prerr_endline (Printf.sprintf "%s found in deep_parameter_defaults_table." id);
) deep_parameter_defaults_table;
*)
  let deep_bindings_table =
    binding_table_of_list deep_bindings in

(*  prerr_endline (Printf.sprintf "\nDeep_bindings_table.\n");
  Hashtbl.iter
    (fun id _bd ->
  prerr_endline (Printf.sprintf "%s found in deep_bindings_table." id);
) deep_bindings_table;
*)
  Hashtbl.iter
    (fun id bd ->
(*if id = Mdl_ast_functions.treat_as_atomic_unit_ident then
  prerr_endline (Printf.sprintf "%s found in deep_defaults_table." id);*)
     if not (Hashtbl.mem deep_bindings_table id)
     then
(begin
(*  prerr_endline (Printf.sprintf "%s added in deep_bindings_table." id);*)
 Hashtbl.add deep_bindings_table id bd
end)
    )
    deep_parameter_defaults_table;

(*
  prerr_endline (Printf.sprintf "\nAFTER inheritance, deep_bindings_table is\n");
  Hashtbl.iter
    (fun id _bd ->
  prerr_endline (Printf.sprintf "%s found in deep_bindings_table." id);
) deep_bindings_table;
*)

  deep_bindings_table
;;

let explicit_block_type_unknown = Explicit_block_source_type "SimportUnknown"
;;

let find_explicit_block_interface
    (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces)
    explicit_block_type =

  let find_block_in_interface intf block_type =
    let tbl = intf.ei_table in
    if Hashtbl.mem tbl block_type then
      Hashtbl.find tbl block_type else raise Not_found in

  let rec loop block_type = function
  | [] -> raise Not_found
  | intf :: intfs ->
    try find_block_in_interface intf block_type with
    | Not_found -> loop block_type intfs in

  try loop explicit_block_type explicit_interfaces with
  | Not_found ->
    let ty_name = string_of_explicit_block_type explicit_block_type in
    Say.warning
      (Printf.sprintf
         "Type %s not found in pervasives; please add it. \
          Replacing block type %s by an empty super block."
         ty_name ty_name);
    loop explicit_block_type_unknown explicit_interfaces
;;

let mem_explicit_block_interface
    (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces)
    explicit_block_type =

  let mem_block_in_interface intf block_type =
    let tbl = intf.ei_table in
    Hashtbl.mem tbl block_type in

  let rec loop block_type = function
  | [] -> false
  | intf :: intfs ->
    mem_block_in_interface intf block_type || loop block_type intfs in

  loop explicit_block_type explicit_interfaces
;;

let separate_deep_bindings
    (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces)
    deep_model_defaults
    deep_block (deep_block_type : Mdl_block_types.block_type) deep_bindings =

  let explicit_block_type = explicit_block_type deep_block in

  let inherited_deep_bindings_table =
    (* No inheritance for references, just use the block bindings as table. *)
    if deep_block_type = Mdl_block_types.Reference then
      binding_table_of_list deep_bindings
    else
    (* The true thing: inherit from the model defaults. *)
      inherit_deep_bindings deep_model_defaults
        deep_block_type deep_bindings in

  let explicit_block_interface =
    find_explicit_block_interface explicit_interfaces explicit_block_type in
  let ebi_parameters_table = explicit_block_interface.ebi_parameters in

  let block_parameters, block_bindings =
    Hashtbl.fold
      (fun id bd (bp, bb) ->
       if Hashtbl.mem ebi_parameters_table id
       then (bd :: bp, bb)
       else (bp, bd :: bb))
      inherited_deep_bindings_table
      ([], []) in
  let deep_block_parameters_table =
    binding_table_of_list block_parameters
  and deep_bindings_table =
    binding_table_of_list block_bindings in

  deep_block_parameters_table, deep_bindings_table
;;

let inherit_intrinsic_properties deep_model_defaults
    (ip as _intrinsic_properties) =

  let deep_block_graphical_defaults = deep_model_defaults.deep_model_block_graphical_defaults in
  let defaults_intrinsic_properties, _ =
    separate_deep_block_properties
      (List.map (fun d -> Deep_block_graphical_default d) deep_block_graphical_defaults) in
  {
    id_background_color =
      (let opt = ip.id_background_color in
       if opt = None
       then defaults_intrinsic_properties.id_background_color
       else opt);
    id_drop_shadow =
      (let opt = ip.id_drop_shadow in
       if opt = None
       then defaults_intrinsic_properties.id_drop_shadow
       else opt);
    id_foreground_color =
      (let opt = ip.id_foreground_color in
       if opt = None
       then defaults_intrinsic_properties.id_foreground_color
       else opt);
    id_font =
      (let deep_font =
         let font_opt = ip.id_font
         and id_font_default_opt = defaults_intrinsic_properties.id_font in
         inherit_default_option_in_deep_font_option
           id_font_default_opt font_opt in
       Some deep_font);
    id_mirror =
      (let opt = ip.id_mirror in
       if opt = None
       then defaults_intrinsic_properties.id_mirror
       else opt);
    id_name_placement =
      (let opt = ip.id_name_placement in
       if opt = None
       then defaults_intrinsic_properties.id_name_placement
       else opt);
    id_orientation =
      (let opt = ip.id_orientation in
       if opt = None
       then defaults_intrinsic_properties.id_orientation
       else opt);
    id_ports =
      (let opt = ip.id_ports in
       if opt = None
       then defaults_intrinsic_properties.id_ports
       else opt);
    id_ports_description =
      (let opt = ip.id_ports_description in
       if opt = None
       then defaults_intrinsic_properties.id_ports_description
       else opt);
    id_position =
      (let opt = ip.id_position in
       if opt = None
       then defaults_intrinsic_properties.id_position
       else opt);
    id_rotation =
      (let opt = ip.id_rotation in
       if opt = None
       then defaults_intrinsic_properties.id_rotation
       else opt);
    id_show_name =
      (let opt = ip.id_show_name in
       if opt = None
       then defaults_intrinsic_properties.id_show_name
       else opt);
(*    id_treat_as_atomic_unit =
      (let opt = ip.id_treat_as_atomic_unit in
       if opt = None
       then defaults_intrinsic_properties.id_treat_as_atomic_unit
       else opt);*)
    id_sid =
      (let opt = ip.id_sid in
       if opt = None
       then defaults_intrinsic_properties.id_sid
       else opt);
    id_state =
      (let opt = ip.id_state in
       if opt = None
       then defaults_intrinsic_properties.id_state
       else opt);
    id_tag =
      (let opt = ip.id_tag in
       if opt = None
       then defaults_intrinsic_properties.id_tag
       else opt);
   id_zorder =
      (let opt = ip.id_zorder in
       if opt = None
       then defaults_intrinsic_properties.id_zorder
       else opt);
  }
;;

(* Computes the definitions of a block, as specified in the block definition.
   No inheritance has been applied yet. *)
let create_explicit_block_all_bindings
    (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces)
    deep_model_defaults
    deep_block block_name (deep_block_type : Mdl_block_types.block_type)
    deep_block_properties =

  let explicit_block_type = explicit_block_type deep_block in

  let correct_intrinsic_properties intrinsic_properties =
    match intrinsic_properties.id_mirror,
          intrinsic_properties.id_rotation,
          intrinsic_properties.id_orientation with
    | Some _, Some _, None -> intrinsic_properties
    | None, None, Some (mirror, rotation) -> {
        intrinsic_properties with
          id_mirror = Some mirror;
          id_rotation = Some rotation;
          id_orientation = None;
      }
    | None, None, None -> intrinsic_properties
    | _, _, _ ->
      explicit_error
        (Printf.sprintf
           "Incorrectly defined orientation of block %S (with block type %s)."
           block_name (string_of_explicit_block_type explicit_block_type)) in

  (* Properties as defined in the block *)
  let intrinsic_properties, deep_bindings =
    separate_deep_block_properties deep_block_properties in

  let inherited_intrinsic_properties =
    inherit_intrinsic_properties deep_model_defaults intrinsic_properties in

  let inherited_intrinsic_properties =
    correct_intrinsic_properties inherited_intrinsic_properties in

  let explicit_block_parameters_table, explicit_block_specific_binding_table =
    separate_deep_bindings
      explicit_interfaces deep_model_defaults
      deep_block deep_block_type deep_bindings in

  let explicit_block_graphical, explicit_block_optional_graphical =
    match inherited_intrinsic_properties with
    | {
        id_background_color = Some bg;
        id_foreground_color = Some fg;
        id_drop_shadow = ds;
        id_name_placement = np;
        id_show_name = Some sn;
(*        id_treat_as_atomic_unit = aau;*)
        id_position = Some pos;
        id_rotation = Some rot;
        id_mirror = Some mir;
        id_sid = sid;
        id_orientation = _ori;
        id_ports = (ports : Mdl_deep_ast.deep_ports option);
        id_font = Some deep_font;
        id_state = state;
        id_tag = tag;
        id_zorder = _z;
        id_ports_description = ports_desc;
      } ->
      let explicit_ports_description =
        match ports_desc with
        | None ->
          let explicit_block_interface =
            find_explicit_block_interface
              explicit_interfaces explicit_block_type in
          explicit_block_interface.ebi_ports_description
        | Some ports_desc -> ports_desc in
      let ports =
        match ports with
        | None -> []
        | Some ports -> ports in

      {
        explicit_block_name = block_name;
        explicit_block_background_color = bg;
        explicit_block_foreground_color = fg;
        explicit_block_mirror = mir;
        explicit_block_ports = ports;
        explicit_block_ports_description = explicit_ports_description;
        explicit_block_position = pos;
        explicit_block_rotation = rot;
        explicit_block_show_name = sn;
      },
      {
        explicit_block_font = explicit_font_of_full_deep_font deep_font;
        explicit_block_state = state;
        explicit_block_tag = tag;
        explicit_block_drop_shadow = ds;
        explicit_block_name_placement = np;
        explicit_block_sid = sid;
      }
    | {
        id_background_color = bg;
        id_foreground_color = fg;
        id_drop_shadow = _ds;
        id_name_placement = _np;
        id_show_name = sn;
(*        id_treat_as_atomic_unit = aau;*)
        id_position = pos;
        id_rotation = rot;
        id_mirror = mir;
        id_sid = _sid;
        id_orientation = _ori;
        id_ports = ports;
        id_font = font;
        id_state = _state;
        id_tag = _tag;
        id_zorder = _z;
        id_ports_description = ports_desc;
      } ->
      let s = if bg = None then "bg " else "" in
      let s = if fg = None then s ^ "fg " else s in
      let s = if sn = None then s ^ "sn " else s in
(*      let s = if aau = None then s ^ "aau " else s in*)
      let s = if pos = None then s ^ "pos " else s in
      let s = if rot = None then s ^ "rot " else s in
      let s = if mir = None then s ^ "mir " else s in
      let s = if ports = None then s ^ "ports " else s in
      let s = if ports_desc = None then s ^ "ports description " else s in
      let s = if font = None then s ^ "font " else s in
      prerr_endline (
        Printf.sprintf "In file %S, block %s, property %s is missing"
          (Configuration.get_source_file ()) block_name s);
      assert false in

  {
    explicit_block_parameters = explicit_block_parameters_table;
    explicit_block_specific_binding_table =
      explicit_block_specific_binding_table;
    explicit_block_graphical = explicit_block_graphical;
    explicit_block_optional_graphical = explicit_block_optional_graphical;
  }
;;

let explicit_array array_description = array_description
;;

let explicit_object object_description = object_description
;;

let explicit_line default_font deep_line_source deep_line =

  let explicit_line_body {
      deep_line_font = deep_font_opt;
      deep_line_source = _;
      deep_line_destination = deep_line_destination_opt;
      deep_line_branches = deep_line_branches;
      deep_line_name = deep_line_name;
      deep_line_labels = deep_line_labels;
      deep_line_points = deep_line_points;
  } =
    let explicit_font =
      explicit_font_of_deep_font (Some default_font) deep_font_opt in
    {
      explicit_line_font = explicit_font;
      explicit_line_source = deep_line_source;
      explicit_line_destination = deep_line_destination_opt;
      explicit_line_branches = deep_line_branches;
      explicit_line_name = deep_line_name;
      explicit_line_labels = deep_line_labels;
      explicit_line_points = deep_line_points;
    } in

  match deep_line with
  | Deep_line_connection deep_line_body ->
    Explicit_line_connection (explicit_line_body deep_line_body)
  | Deep_line_directed deep_line_body ->
    Explicit_line_directed (explicit_line_body deep_line_body)
;;

let explicit_lines deep_model_defaults deep_lines =

  let default_font = deep_model_defaults.deep_model_line_graphical_defaults in

  let rec loop accu = function
    | [] -> accu
    | Deep_line_connection {
        deep_line_source = None; _
      } :: deep_lines ->
      Say.warning "Line connection without source was dropped";
      loop accu deep_lines
    | Deep_line_connection {
        deep_line_destination = None;
        deep_line_branches = [];
        _
      } :: deep_lines ->
      Say.warning "Line connection without destination was dropped";
      loop accu deep_lines
    | Deep_line_connection {
        deep_line_source = Some csrc;
        _
      } as deep_line :: deep_lines ->
      let eline = explicit_line default_font csrc deep_line in
      loop (eline :: accu) deep_lines
    | Deep_line_directed {
        deep_line_source = None; _
      } :: deep_lines ->
      Say.warning "Line directed without source was dropped";
      loop accu deep_lines
    | Deep_line_directed {
        deep_line_destination = None;
        deep_line_branches = [];
        _
      } :: deep_lines ->
      Say.warning "Line directed without destination was dropped";
      loop accu deep_lines
    | Deep_line_directed {
        deep_line_source = Some csrc;
        _
      } as deep_line :: deep_lines ->
      let eline = explicit_line default_font csrc deep_line in
      loop (eline :: accu) deep_lines in
  loop [] deep_lines
;;

let fields_of_annotation_graphical_defaults model_annotation_graphical_defaults =
  let rec loop font_opt fcs accu = function
  | [] -> font_opt, List.rev fcs, List.rev accu
  | mad :: mads ->
    match mad with
    | Mdl_ast.Horizontal_alignment _
    | Mdl_ast.Interpreter _
    | Mdl_ast.Text_as_click_cb _
    | Mdl_ast.Tex_mode _
    | Mdl_ast.Vertical_alignment _
    | Mdl_ast.Click_fcn _ -> loop font_opt fcs (mad :: accu) mads
    | Mdl_ast.Font_and_color fc ->
      begin match fc with
      | Deep_font dfn ->
        if font_opt = None then loop (Some dfn) fcs accu mads else
        explicit_error (Printf.sprintf "Duplicated default annotation font.")
      | ( Deep_background _
      |   Deep_drop_shadow _
      |   Deep_foreground _ ) -> loop font_opt (fc :: fcs) accu mads
      end in
  loop None [] [] model_annotation_graphical_defaults
;;

let inherit_annotation_graphical_defaults dads deep_annotation_graphical_defaults =
  let same_dad dad1 dad2 =
    match dad1, dad2 with
    | Mdl_ast.Horizontal_alignment _, Mdl_ast.Horizontal_alignment _
    | Mdl_ast.Interpreter _, Mdl_ast.Interpreter _
    | Mdl_ast.Text_as_click_cb _, Mdl_ast.Text_as_click_cb _
    | Mdl_ast.Tex_mode _, Mdl_ast.Tex_mode _
    | Mdl_ast.Vertical_alignment _, Mdl_ast.Vertical_alignment _
    | Mdl_ast.Click_fcn _, Mdl_ast.Click_fcn _ -> true
    | Mdl_ast.Font_and_color _, Mdl_ast.Font_and_color _ -> assert false
    | (Mdl_ast.Horizontal_alignment _ |
       Mdl_ast.Interpreter _ |
       Mdl_ast.Text_as_click_cb _ | Mdl_ast.Tex_mode _ |
       Mdl_ast.Vertical_alignment _ | Mdl_ast.Font_and_color _ |
       Mdl_ast.Click_fcn _),
      (Mdl_ast.Horizontal_alignment _ |
       Mdl_ast.Interpreter _ |
       Mdl_ast.Text_as_click_cb _ | Mdl_ast.Tex_mode _ |
       Mdl_ast.Vertical_alignment _ | Mdl_ast.Font_and_color _ |
       Mdl_ast.Click_fcn _) -> false in

  let rec loop accu = function
    | [] -> accu
    | dad :: dads ->
      loop (dad :: List.filter (same_dad dad) accu) dads in

  loop dads deep_annotation_graphical_defaults
;;

let inherit_annotation_graphical mdfcs deep_font_and_colors =

  let same_dfc dfc1 dfc2 =
    match dfc1, dfc2 with
    | Deep_font _, Deep_font _
    | Deep_background _, Deep_background _
    | Deep_drop_shadow _, Deep_drop_shadow _
    | Deep_foreground _, Deep_foreground _ -> true
    | (Deep_font _ | Deep_background _ |
       Deep_drop_shadow _ | Deep_foreground _),
      (Deep_font _ | Deep_background _ |
       Deep_drop_shadow _ | Deep_foreground _) -> false in

  let rec loop accu = function
    | [] -> accu
    | dfc :: dfcs ->
      loop (dfc :: List.filter (same_dfc dfc) accu) dfcs in

  loop mdfcs deep_font_and_colors
;;

let explicit_annotation deep_model_defaults deep_annotation =
  let model_annotation_graphical_defaults =
    deep_model_defaults.deep_model_annotation_graphical_defaults in
  let (font_default_opt, mdfcs, dads) =
    fields_of_annotation_graphical_defaults model_annotation_graphical_defaults in

  match deep_annotation with
  | {
      deep_annotation_name = annotation_name;
      deep_annotation_position = deep_annotation_position;
      deep_annotation_font = deep_font;
      deep_annotation_graphical = deep_font_and_colors;
      deep_annotation_graphical_defaults = deep_annotation_graphical_defaults;
    } ->

    {
      explicit_annotation_name = annotation_name;
      explicit_annotation_position = deep_annotation_position;
      explicit_annotation_font =
        explicit_font_of_deep_font font_default_opt (Some deep_font);
      explicit_annotation_graphical =
        inherit_annotation_graphical mdfcs deep_font_and_colors;
      explicit_annotation_graphical_defaults =
        inherit_annotation_graphical_defaults dads deep_annotation_graphical_defaults;
    }
;;

let rec explicit_block
    (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces)
    deep_model_defaults deep_block =

  let explicit_block_type = explicit_block_type deep_block in

  match deep_block with
  | Deep_block_reference {
      deep_block_ref_name = block_name;
      deep_block_ref_source_type = _deep_block_source_type;
      deep_block_ref_source_block = block_source_block;
      deep_block_ref_body = deep_block_body_elements;
      deep_block_ref_sid = deep_block_ref_sid;
    } ->
    (* The block source type should be the source type of a subsystem in
       the explicit_interfaces *)
    let explicit_block_known =
      mem_explicit_block_interface explicit_interfaces explicit_block_type in

    let deep_block_type = Mdl_block_types.Reference in

    let explicit_block_body =
      explicit_block_body
        explicit_interfaces deep_model_defaults
        deep_block block_name deep_block_type deep_block_body_elements in
    Explicit_block_reference {
      explicit_block_ref_name = block_name;
      explicit_block_ref_type = explicit_block_type;
      explicit_block_ref_source_block = block_source_block;
      explicit_block_ref_body = explicit_block_body;
      explicit_block_ref_sid = deep_block_ref_sid;
      explicit_block_ref_known = explicit_block_known;
    }
  | Deep_block_regular {
      deep_block_reg_name = block_name;
      deep_block_reg_type = deep_block_type;
      deep_block_reg_body = deep_block_body_elements;
      deep_block_reg_sid = deep_block_ref_sid;
    } ->
    (* The block source type should be the type of a block in
       the explicit_interfaces *)
    let explicit_block_known =
      mem_explicit_block_interface explicit_interfaces explicit_block_type in

    (* If we wanted to merge explicit block regular and explicit block
       reference, we could have define a kind of fake source block type for
       regular blocks, something like:
       let source_block_type = "Simulink" in
    *)

    let explicit_block_body =
      explicit_block_body
        explicit_interfaces deep_model_defaults
        deep_block block_name deep_block_type deep_block_body_elements in

    let explicit_treat_as_atomic_unit =
      let block_bindings = explicit_block_body.explicit_block_bindings in
      let binding_table = block_bindings.explicit_block_specific_binding_table in
      if Hashtbl.mem binding_table
           Mdl_ast_functions.treat_as_atomic_unit_ident then
        let { Binding.bound_ident = _; bound_value = v; } =
          Hashtbl.find binding_table
            Mdl_ast_functions.treat_as_atomic_unit_ident in
        Some (bool_of_deep_value v)
      else None in

    Explicit_block_regular {
      explicit_block_reg_name = block_name;
      explicit_block_reg_type = explicit_block_type;
      explicit_block_reg_body = explicit_block_body;
      explicit_block_reg_sid = deep_block_ref_sid;
      explicit_block_reg_known = explicit_block_known;
      explicit_block_reg_treat_as_atomic_unit = explicit_treat_as_atomic_unit;
    }

and explicit_block_body
    (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces)
    deep_model_defaults
    deep_block block_name (deep_block_type : Mdl_block_types.block_type)
    deep_block_body_elements =

  let deep_block_properties_option,
      explicit_array_option,
      explicit_system_option,
      explicit_object_option =

    let rec loop (dbdo, dado, dso, doo as accu) = function
      | [] -> accu
      | body_element :: deep_block_body_elements ->
        let accu =
          match dbdo, dado, dso, doo, body_element with
          | None, dado, dso, doo, Deep_block_bindings deep_block_properties ->
            Some deep_block_properties, dado, dso, doo
          | dbdo, None, dso, doo, Deep_block_array deep_array_description ->
            dbdo, Some (explicit_array deep_array_description), dso, doo
          | dbdo, dado, None, doo, Deep_block_system deep_system ->
            let exp_system =
              explicit_system
                explicit_interfaces deep_model_defaults deep_system in
            dbdo, dado, Some exp_system, doo
          | dbdo, dado, dso, None, Deep_block_object deep_object_description ->
            dbdo, dado, dso, Some (explicit_object deep_object_description)
          | _, _, _, _, Deep_block_bindings _ ->
            explicit_error
              (Printf.sprintf
                 "explicit_block_body: duplicated defaults body_element")
          | _, _, _, _, Deep_block_array _ ->
            explicit_error
              (Printf.sprintf
                 "explicit_block_body: duplicated array body_element")
          | _, _, _, _, Deep_block_system _ ->
            explicit_error
              (Printf.sprintf
                 "explicit_block_body: duplicated system body_element")
          | _, _, _, _, Deep_block_object _ ->
            explicit_error
              (Printf.sprintf
                 "explicit_block_body: duplicated object body_element") in
        loop accu deep_block_body_elements in

    loop (None, None, None, None) deep_block_body_elements in

  let deep_block_properties =
    match deep_block_properties_option with
    | None -> []
    | Some deep_block_properties -> deep_block_properties in

  let explicit_block_bindings =
    create_explicit_block_all_bindings
      explicit_interfaces deep_model_defaults
      deep_block block_name deep_block_type
      deep_block_properties in

  {
    explicit_block_bindings = explicit_block_bindings;
    explicit_block_array = explicit_array_option;
    explicit_block_system = explicit_system_option;
    explicit_block_object = explicit_object_option;
  }

and explicit_system
    (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces)
    deep_model_defaults deep_system =
  match deep_system with
  | {
      deep_system_name = system_name;
      deep_system_location = system_location;
      deep_system_bindings = deep_bindings;
      deep_system_blocks = deep_system_blocks;
      deep_system_lines = deep_lines;
      deep_system_annotations = deep_annotations;
    } ->
    let tbl =
      binding_table_of_list deep_bindings in
(* Fixme : should also inherit from deep_model_defaults *)
    {
      explicit_system_name = system_name;
      explicit_system_location = system_location;
      explicit_system_bindings = tbl;
      explicit_system_blocks =
        List.map (explicit_block explicit_interfaces deep_model_defaults)
          deep_system_blocks;
      explicit_system_lines = explicit_lines deep_model_defaults deep_lines;
      explicit_system_annotations =
        List.map (explicit_annotation deep_model_defaults)
          deep_annotations;
    }
;;

let explicit_model_configuration body_kind deep_model_configuration_section =
  let find_active_conf sections = function
    | Some { Mdl_ast.configuration_object_id = id; _ } ->
      Some (try
         List.find
           (fun conf ->
              let conf_id = conf.deep_configuration_object_id in
              (*prerr_endline (Printf.sprintf "Found config %d" conf_id);*)
              conf_id = id)
           sections with
       | Not_found ->
         explicit_error (Printf.sprintf
           "configuration set section number %d not found."
           id))
    | None ->
      match sections with
      | c :: _ -> Some c
      | [] ->
        begin match body_kind with
        | Library ->
          Say.warning "configuration set section not found";
          None
        | Model -> explicit_error "configuration set section not found"
        end in
  let active_conf =
    find_active_conf
      deep_model_configuration_section.deep_model_configurations
      deep_model_configuration_section.deep_model_configuration_set_section in
  {
    explicit_graphical_parameters =
      deep_model_configuration_section.deep_graphical_parameters;
    explicit_configuration_bindings =
      deep_model_configuration_section.deep_configuration_bindings;
    explicit_vendor_bindings =
      deep_model_configuration_section.deep_vendor_bindings;
    explicit_active_configuration = active_conf;
    explicit_configurations =
      deep_model_configuration_section.deep_model_configurations;
    explicit_configuration_set_section =
      deep_model_configuration_section.deep_model_configuration_set_section;
  }
;;

let explicit_model_body
    body_kind
    (explicit_interfaces :
     Mdl_interface_explicit_ast.explicit_interfaces)
    deep_model_body =

  match deep_model_body with
  | {
      deep_model_name = model_name;
      deep_model_configuration_section = deep_model_configuration;
      deep_model_defaults = deep_model_defaults;
      deep_model_system = deep_system;
      deep_model_workspace = deep_model_workspace;
    } ->
(** FIXME
    let tenv =
      Mdl_translation_env.make_translation_env
        explicit_interfaces deep_model_defaults in
*)
    {
      explicit_model_name = model_name;
      explicit_model_configuration =
        explicit_model_configuration body_kind deep_model_configuration;
      explicit_model_system =
        explicit_system
          explicit_interfaces deep_model_defaults deep_system;
      explicit_model_workspace = deep_model_workspace;
    }
;;

let make_explicit_model_body
  body_kind
  (explicit_interfaces :
   Mdl_interface_explicit_ast.explicit_interfaces) dml =
  match dml with
  | {
      deep_model_body = deep_model_body;
      deep_model_matdata = matdata_records;
      deep_model_stateflow = stateflow_section_items;
    } ->
    {
      explicit_model_body =
        explicit_model_body body_kind explicit_interfaces deep_model_body;
      explicit_matdata = matdata_records;
      explicit_stateflow = stateflow_section_items;
    }
;;

let make_explicit_model = make_explicit_model_body Model;;
let make_explicit_library = make_explicit_model_body Library;;

let implementation_to_explicit_ast
      (explicit_interfaces :
       Mdl_interface_explicit_ast.explicit_interfaces) = function
  | Deep_implementation_model dml ->
    Mdl_explicit_ast.Explicit_model
      (make_explicit_model explicit_interfaces dml)
  | Deep_implementation_library dml ->
    Mdl_explicit_ast.Explicit_library
      (make_explicit_library explicit_interfaces dml)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
