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

(* From parse tree to deep syntax:
   - we perform various validity checks on the tree obtained from the parser,
   - we build explicit record representations of data instead of simple
     values with associated so-called property lists.
*)

open Mdl_block_types;;
open Mdl_ast;;
open Mdl_deep_ast;;

let deep_bool_of_natural = function
  | 0 -> false
  | _ -> true
;;

let deep_ast_error msg =
  Say.fatal_error (
    Printf.sprintf "Mdl_ast_to_deep_ast: in MDL file %S, %s"
      (Configuration.get_source_file ())
      msg
  )
;;

let deep_ast_warning msg =
  Say.warning (
    Printf.sprintf "Mdl_ast_to_deep_ast: in MDL file %S, %s"
      (Configuration.get_source_file ())
      msg
  )
;;

let natural_of_deep_value message = function
  | Deep_int s -> int_of_string s
  | Deep_bool _(*bool*)
  | Deep_float _(*string*)
  | Deep_string _(*string*)
  | Deep_ident _(*ident*)
  | Deep_bindings _(*deep_bindings*)
  | Deep_vector _(*deep_value_list*)
  | Deep_matrix _(*deep_value_list*) ->
    deep_ast_error (Printf.sprintf "Unknown natural for %s" message)
;;

let deep_points a =
  let deep_point v =
    let len = Array.length v in
    if len <> 2 then
      deep_ast_error
        (Printf.sprintf "Invalid point definition %d" len) else
    {
      deep_x = v.(0);
      deep_y = v.(1);
    } in
  Array.to_list (Array.map deep_point a)
;;

let string_of_block_sid bl_sid =
  match bl_sid with
  | Sid_natural n -> string_of_int n
  | Sid_string s -> s
;;

let deep_mdl_string (s, sl) =
  match sl with
  | [] -> s
  | sl -> String.concat "" (s :: sl)
;;

let deep_simple_model_value = function
  | Bool bool -> Deep_bool bool
  | Float string -> Deep_float string
  | Int string -> Deep_int string
  | String string -> Deep_string string
  | Mdl_string mdl_string -> Deep_string (deep_mdl_string mdl_string)
;;

let deep_port_enable = deep_bool_of_natural
and deep_port_trigger = deep_bool_of_natural
and deep_port_state = deep_bool_of_natural
and deep_port_ifaction = deep_bool_of_natural
;;

let deep_zorder z = int_of_string z;;

let default_deep_ports_description nin nout = {
  port_nin = nin;
  port_nout = nout;
  port_enable = false;
  port_trigger = false;
  port_state = false;
  port_niin = 0;
  port_niout = 0;
  port_ifaction = false;
}
;;

let deep_ports_description ports_description =

  let default_ports_description = default_deep_ports_description 0 0 in

  match ports_description with
  | [] -> default_ports_description
  | [ port_nin; ] ->
    { default_ports_description with port_nin = port_nin; }
  | [ port_nin; port_nout; ] ->
    { default_ports_description with
      port_nin = port_nin; port_nout = port_nout; }
  | [ port_nin; port_nout; port_enable; ] ->
    { default_ports_description with
      port_nin = port_nin; port_nout = port_nout;
      port_enable = deep_port_enable port_enable; }
  | [ port_nin; port_nout; port_enable; port_trigger; ] ->
    { default_ports_description with
      port_nin = port_nin; port_nout = port_nout;
      port_enable = deep_port_enable port_enable;
      port_trigger = deep_port_trigger port_trigger; }
  | [ port_nin; port_nout; port_enable; port_trigger; port_state; ] ->
    { default_ports_description with
      port_nin = port_nin; port_nout = port_nout;
      port_enable = deep_port_enable port_enable;
      port_trigger = deep_port_trigger port_trigger;
      port_state = deep_port_state port_state; }
  | [ port_nin; port_nout; port_enable; port_trigger; port_state;
      port_niin; ] ->
    { default_ports_description with
      port_nin = port_nin; port_nout = port_nout;
      port_enable = deep_port_enable port_enable;
      port_trigger = deep_port_trigger port_trigger;
      port_state = deep_port_state port_state;
      port_niin = port_niin; }
  | [ port_nin; port_nout; port_enable; port_trigger; port_state;
      port_niin; port_niout; ] ->
    { default_ports_description with
      port_nin = port_nin; port_nout = port_nout;
      port_enable = deep_port_enable port_enable;
      port_trigger = deep_port_trigger port_trigger;
      port_state = deep_port_state port_state;
      port_niin = port_niin; port_niout = port_niout; }
  | [ port_nin; port_nout; port_enable; port_trigger;
      port_state; port_niin; port_niout; port_ifaction; ] ->
    { port_nin = port_nin; port_nout = port_nout;
      port_enable = deep_port_enable port_enable;
      port_trigger = deep_port_trigger port_trigger;
      port_state = deep_port_state port_state;
      port_niin = port_niin; port_niout = port_niout;
      port_ifaction = deep_port_ifaction port_ifaction; }
  | _ -> assert false
;;

let rec deep_model_value = function
  | Value_simple smv -> deep_simple_model_value smv
  | Value_ident ident -> Deep_ident ident
  | Value_bindings bindings -> Deep_bindings (deep_bindings bindings)
  | Value_vector svs -> Deep_vector (List.map deep_simple_model_value svs)
  | Value_matrix vs -> Deep_matrix (List.map deep_model_value vs)

and deep_bindings bds = List.map deep_binding bds

and deep_binding = function
  | { Binding.bound_ident = _; bound_value = v; } as bdg ->
    { bdg with Binding.bound_value = deep_model_value v; }
;;

let deep_state_item = deep_simple_model_value
and deep_tag_item = deep_simple_model_value

and deep_block_binding = deep_binding
;;

let deep_placement = function
  | "normal" -> Deep_placement_normal
  | "alternate" -> Deep_placement_alternate
  | s -> deep_ast_error (Printf.sprintf "unknown placement %S" s)
;;

let deep_port_bindings bds =

  let rec loop accu = function
  | [] -> accu
  | Port_binding binding :: l -> loop (deep_binding binding :: accu) l
  | Port_vendor_binding _vendor_binding :: l -> loop accu l
  | Port_array _array :: l -> loop accu l in

  loop [] bds
;;

let deep_block_port = function
  | {
      port_number = num;
      port_name = name;
      port_bindings = bindings;
    } ->
    {
      deep_port_number = num;
      deep_port_name = name;
      deep_port_bindings = deep_port_bindings bindings;
    }
;;

let rgb_color_of_string s =
  let ib = Scanf.Scanning.from_string s in
  Scanf.kscanf ib
    (fun _ _ -> deep_ast_error (Printf.sprintf "unknown color ``%s''" s))
    " [ %f , %f , %f ] "
    (fun r g b -> Deep_rgb { red = r; green = g; blue = b; })
;;

let deep_color = function
  | "red" -> Deep_red
  | "green" -> Deep_green
  | "blue" -> Deep_blue
  | "cyan" -> Deep_cyan
  | "magenta" -> Deep_magenta
  | "yellow" -> Deep_yellow
  | "white" -> Deep_white
  | "black" -> Deep_black
  | "grey" | "gray" -> Deep_grey
  | "orange" -> Deep_orange
  | "lightRed" -> Deep_lightred
  | "lightGreen" -> Deep_lightgreen
  | "lightBlue" -> Deep_lightblue
  | "lightGrey" | "lightGray" -> Deep_lightgrey
  | "darkRed" -> Deep_darkred
  | "darkGreen" -> Deep_darkgreen
  | "darkBlue" -> Deep_darkblue
  | "darkGrey" | "darkGray" -> Deep_darkgrey
  | s -> rgb_color_of_string s
;;

let deep_position = function
  | [ x; y; z; t; ] ->
    { xmin = x; ymin = y; xmax = z; ymax = t; }
  | l ->
    deep_ast_error
      (Printf.sprintf
         "incorrect number of coordinates:\
       \n need 4 natural numbers, but got %d"
         (List.length l))
;;

let deep_annotation_position = function
  | [ x; y; ] -> { xpos = x; ypos = y; }
  | l ->
    deep_ast_error
      (Printf.sprintf
         "incorrect number of coordinates for annotation position:\
       \n need 2 natural numbers, but got %d"
         (List.length l))
;;

let deep_font_angle = function
  | "normal" -> Angle_normal
  | "italic" -> Angle_italic
  | "oblique" -> Angle_oblique
  | s -> deep_ast_error (Printf.sprintf "unknown font angle %S" s)

and deep_font_weight = function
  | "normal" -> Weight_normal
  | "bold" -> Weight_bold
  | s -> deep_ast_error (Printf.sprintf "unknown font weight %S" s)
;;

let deep_font = function
  | {
      Mdl_basics.font_name = fn;
      font_angle = fa;
      font_size = fs;
      font_weight = fw;
    }  ->
    {
       deep_font_name = Some fn;
       deep_font_angle = Some (deep_font_angle fa);
       deep_font_size = Some fs;
       deep_font_weight = Some (deep_font_weight fw);
    }
;;

let deep_font_and_color = function
  | Background c -> Deep_background (deep_color c)
  | Drop_shadow b -> Deep_drop_shadow b
  | Font_item _fit -> deep_ast_error "deep_font_and_color: spurious font_item"
  | Foreground c -> Deep_foreground (deep_color c)
;;

let string_of_natural = string_of_int;;

let deep_font_of_font_items fis =
  let df = {
    deep_font_name = None;
    deep_font_angle = None;
    deep_font_size = None;
    deep_font_weight = None;
  } in
  let rec loop df = function
  | [] -> df
  | fi :: fis ->
    match fi, df with
    | Font_angle fta,
      { deep_font_angle = None;
        deep_font_name = _; deep_font_size = _; deep_font_weight = _; } ->
      loop { df with deep_font_angle = Some (deep_font_angle fta); } fis
    | Font_angle fta, _ ->
      deep_ast_error (
        Printf.sprintf
          "duplicated font angle specification (%s)"
          fta)

    | Font_name ftn,
      { deep_font_angle = _; deep_font_name = None;
        deep_font_size = _; deep_font_weight = _; } ->
      loop { df with deep_font_name = Some ftn; } fis
    | Font_name ftn, _ ->
      deep_ast_error (
        Printf.sprintf
          "duplicated font name specification (%s)"
          ftn)

    | Font_size fts,
      { deep_font_angle = _; deep_font_name = _; deep_font_size = None;
        deep_font_weight = _; } ->
      loop { df with deep_font_size = Some fts; } fis
    | Font_size fts, _ ->
      deep_ast_error (
        Printf.sprintf "duplicated font size specification (%s)"
        (string_of_natural fts))

    | Font_weight ftw,
      { deep_font_angle = _; deep_font_name = _; deep_font_size = _;
        deep_font_weight = None; } ->
      loop { df with deep_font_weight = Some (deep_font_weight ftw); } fis
    | Font_weight ftw, _ ->
      deep_ast_error (
        Printf.sprintf "duplicated font weight specification (%s)"
        ftw) in
  loop df fis
;;

let deep_orientation = function
  | "right" -> Orientation_right
  | "left" -> Orientation_left
  | "up" -> Orientation_up
  | "down" -> Orientation_down
  | s -> deep_ast_error (Printf.sprintf "unknown orientation %s" s)
;;

let deep_block_type_name blis =
  let rec loop
      ty_opt na_opt sid_opt src_ty_opt src_bl_opt accu = function
  | [] -> (ty_opt, na_opt, sid_opt, src_ty_opt, src_bl_opt, accu)
  | bli :: blis ->
    match bli with
    | Block_type bl_type ->
      loop
        (deep_type bl_type ty_opt) na_opt sid_opt
        src_ty_opt src_bl_opt accu blis
    | Block_name bl_name ->
      loop
        ty_opt (deep_name bl_name na_opt) sid_opt
        src_ty_opt src_bl_opt accu blis
    | Block_sid bl_sid ->
      loop
        ty_opt na_opt (deep_sid bl_sid sid_opt)
        src_ty_opt src_bl_opt accu blis
    | Block_source_block bl_src_block ->
      loop
        ty_opt na_opt sid_opt
        src_ty_opt (deep_path bl_src_block src_bl_opt)
        accu blis
    | Block_source_type bl_src_type ->
      let src_block_type_opt =
        deep_source_type bl_src_type src_ty_opt in
      let accu =
        match src_ty_opt with
        | None -> accu
        | Some _ ->
          make_source_type_block_binding bl_src_type :: accu in
      loop
        ty_opt na_opt sid_opt
        src_block_type_opt src_bl_opt
        accu blis
    | Block_array _
    | Block_object _
    | Block_system _
    | Block_port _
    | Block_ports_description _
    | Block_position _
    | Block_state _
    | Block_tag _
    | Block_graphical_default _
    | Block_binding _ as bli ->
      loop
        ty_opt na_opt sid_opt
        src_ty_opt src_bl_opt
        (bli :: accu) blis

  and deep_type bl_type = function
    | None -> Some bl_type
    | Some bl_ty ->
      deep_ast_error
        (Printf.sprintf "block type defined twice as %s and %s"
           (Mdl_block_types_print.string_of_block_type bl_ty)
           (Mdl_block_types_print.string_of_block_type bl_type))

  and deep_name bl_name = function
    | None -> Some bl_name
    | Some bl_na ->
      deep_ast_error
        (Printf.sprintf "block name defined twice as %S and %S"
           bl_na bl_name)

  and deep_sid bl_sid = function
    | None -> Some bl_sid
    | Some bl_si ->
      deep_ast_error
        (Printf.sprintf "block sid defined twice as ``%s'' and ``%s''"
           (string_of_block_sid bl_si) (string_of_block_sid bl_sid))

   and deep_source_type bl_src_type = function
     | None -> Some bl_src_type
     | Some bl_ty as opt ->
       deep_ast_warning
         (Printf.sprintf
            "block source type defined twice as %S and %S"
            bl_ty bl_src_type);
       opt

   and make_source_type_block_binding bl_src_type =
     Block_binding {
       Binding.bound_ident = "SourceType";
       bound_value = Value_simple (String bl_src_type);
     }

  and deep_path bl_src_block = function
    | None -> Some bl_src_block
    | Some bl_src ->
      deep_ast_error
        (Printf.sprintf "block source path defined twice as %S and %S"
           bl_src bl_src_block) in

  loop None None None None None [] blis
;;

let deep_model_block_graphical_defaults bds =

  let rec loop (font_items as fis) accu = function
  | [] ->
    let deep_font_and_color =
      Deep_font (deep_font_of_font_items font_items) in
    Deep_block_font_and_color deep_font_and_color :: accu
  | bd :: bds ->
    match bd with
    | Block_mirror bool ->
      loop fis (Deep_block_mirror bool :: accu) bds
    | Block_name_placement string ->
      loop fis
        (Deep_block_name_placement (deep_placement string) :: accu)
        bds
    | Block_orientation string ->
      loop fis
        (Deep_block_orientation (deep_orientation string) :: accu)
        bds
    | Block_rotation natural ->
      loop fis (Deep_block_rotation natural :: accu) bds
    | Block_show_name bool ->
      loop fis (Deep_block_show_name bool :: accu) bds
    | Block_zorder zo ->
      loop fis (Deep_block_zorder (deep_zorder zo) :: accu) bds
    | Block_font_and_color fc ->
      begin match fc with
      | Font_item fitem ->
        loop (fitem :: fis) accu bds
      | Background _ | Drop_shadow _ | Foreground _ as fc ->
        loop fis
          (Deep_block_font_and_color (deep_font_and_color fc) :: accu)
          bds
      end in

  loop [] [] bds
;;

let deep_block_graphical_default bl_graphical_default =
  match bl_graphical_default with
  | Block_mirror bool -> Deep_block_mirror bool
  | Block_name_placement string ->
    Deep_block_name_placement (deep_placement string)
  | Block_orientation string ->
    Deep_block_orientation (deep_orientation string)
  | Block_rotation natural -> Deep_block_rotation natural
  | Block_show_name bool -> Deep_block_show_name bool
  | Block_zorder zo -> Deep_block_zorder (deep_zorder zo)
  | Block_font_and_color fc ->
    begin match fc with
    | Font_item _ ->
      deep_ast_error "deep_block_graphical_default: spurious font item"
    | Background _ | Drop_shadow _ | Foreground _ as fc ->
      Deep_block_font_and_color (deep_font_and_color fc)
    end
;;

let deep_block_items blis =

  let rec loop (font_items as fis) port_bodies accu = function
  | [] ->
    let deep_font_and_color =
      Deep_font (deep_font_of_font_items font_items) in

    Deep_block_graphical_default (Deep_block_font_and_color deep_font_and_color) ::
    if port_bodies <> [] then
      Deep_block_graphical_default (Deep_block_ports port_bodies) :: accu
    else accu

  | bli :: blis ->
    match bli with
    | Block_type bl_type ->
      deep_ast_error (
        Printf.sprintf "spurious block type %S"
          (Mdl_block_types_print.string_of_block_type bl_type))
    | Block_name bl_name ->
      deep_ast_error (
        Printf.sprintf "spurious block name %S" bl_name)
    | Block_source_block bl_source_block ->
      deep_ast_error (
        Printf.sprintf "spurious source block path %S" bl_source_block)
    | Block_source_type bl_source_type ->
      deep_ast_error (
        Printf.sprintf "spurious block type %S" bl_source_type)
    | Block_array _bl_array_description ->
      deep_ast_error
        "spurious array description in block parameter defaults"
    | Block_object _ ->
      deep_ast_error
        "spurious object description in block parameter defaults"
    | Block_system _bl_system_section ->
      deep_ast_error
        "spurious system section in block parameter defaults"
    | Block_port bl_port ->
      loop fis (deep_block_port bl_port :: port_bodies) accu blis
    | Block_ports_description bl_ports_description ->
      loop fis port_bodies
        (Deep_block_graphical_default
           (Deep_block_ports_description
              (deep_ports_description bl_ports_description)) :: accu)
        blis
    | Block_position bl_pos ->
      loop fis port_bodies
        (Deep_block_position (deep_position bl_pos) :: accu)
        blis
    | Block_sid sid ->
      loop fis port_bodies (Deep_block_sid sid :: accu) blis
    | Block_state bl_simple_model_value ->
      loop fis port_bodies
        (Deep_block_state (deep_state_item bl_simple_model_value) :: accu)
        blis
    | Block_tag bl_simple_model_value ->
      loop fis port_bodies
        (Deep_block_tag (deep_tag_item bl_simple_model_value) :: accu)
        blis
    | Block_graphical_default bl_graphical_default ->
      begin match bl_graphical_default with
      | Block_font_and_color fc ->
        begin match fc with
        | Font_item fitem ->
          loop (fitem :: fis) port_bodies accu blis
        | Background _ | Drop_shadow _ | Foreground _ ->
          loop fis port_bodies
            (Deep_block_graphical_default (deep_block_graphical_default bl_graphical_default) :: accu)
            blis
        end
      | Block_mirror _
      | Block_name_placement _
      | Block_orientation _
      | Block_rotation _
      | Block_show_name _
      | Block_zorder _ ->
        loop fis port_bodies
          (Deep_block_graphical_default (deep_block_graphical_default bl_graphical_default) :: accu)
          blis
      end
(*
    | Block_binding { Binding.bound_ident = id; bound_value = v; }
        when id = Mdl_ast_functions.treat_as_atomic_unit_ident ->
prerr_endline "Found block_default treat_as_atomic_unit_ident";
      loop fis port_bodies
        (Deep_block_default
           (Deep_block_treat_as_atomic_unit
              (deep_treat_as_atomic_unit v)) :: accu)
        blis
*)
    | Block_binding bl_binding ->
      loop fis port_bodies
        (Deep_block_binding (deep_block_binding bl_binding) :: accu)
        blis in

  loop [] [] [] blis
;;

let deep_block_array_system blis =
  let rec loop ar_opt sy_opt obj_opt accu = function
  | [] -> (ar_opt, sy_opt, obj_opt, accu)
  | bli :: blis ->
    match bli with
    | Block_array bl_array ->
      loop (check_array bl_array ar_opt) sy_opt obj_opt accu blis
    | Block_system bl_system ->
      loop ar_opt (check_system bl_system sy_opt) obj_opt accu blis
    | Block_object bl_obj ->
      loop ar_opt sy_opt (check_object bl_obj obj_opt) accu blis
    | Block_type _
    | Block_name _
    | Block_source_block _
    | Block_source_type _
    | Block_port _
    | Block_ports_description _
    | Block_position _
    | Block_sid _
    | Block_state _
    | Block_tag _
    | Block_graphical_default _
    | Block_binding _ as bli ->
      loop ar_opt sy_opt obj_opt (bli :: accu) blis
  and check_array bl_array = function
    | None -> Some bl_array
    | Some _bl_ar -> deep_ast_error "block array defined twice"
  and check_system bl_system = function
    | None -> Some bl_system
    | Some _bl_sy -> deep_ast_error "block system defined twice"
  and check_object bl_object = function
    | None -> Some bl_object
    | Some _bl_sy -> deep_ast_error "block object defined twice" in
  loop None None None [] blis
;;

let rec deep_array_description = function
  | {
      array_type = ty;
      array_dimension = d;
      array_bindings = array_items;
      array_propname = prop_name;
    } ->
    let d =
      natural_of_deep_value "array dimension is not a natural"
      (deep_simple_model_value d) in
    let array_items =
      Array.of_list (List.map deep_array_item array_items) in
    let l = Array.length array_items in
    if d <> l then
      deep_ast_error (Printf.sprintf
        "wrong array length: %d items within array of length %d"
        l d);
    {
      deep_array_type = ty;
      deep_array_bindings = array_items;
      deep_array_propname = prop_name;
    }

and deep_array_item = function
  | Array_name array_name ->
    Deep_array_name array_name
  | Array_sub_array array_description ->
    Deep_array_sub_array (deep_array_description array_description)
  | Array_custom_property array_custom_property ->
    Deep_array_custom_property array_custom_property
  | Array_matstruct matstruct_items ->
    Deep_array_matstruct matstruct_items
  | Array_object object_description ->
    Deep_array_object (deep_object_description object_description)
  | Array_vendor_binding vendor_binding ->
    Deep_array_vendor_binding vendor_binding
  | Array_vendor_configset (vendor_name, vendor_items) ->
    Deep_array_vendor_configset (vendor_name, vendor_items)
  | Array_binding binding ->
    Deep_array_binding (deep_binding binding)

and deep_object_description = function
  | {
      object_id = object_id;
      object_classname = class_name_option;
      object_propname = prop_name_option;
      object_items = object_items;
    } ->
    let deep_object_items = deep_object_items object_items in
    {
      deep_object_id = object_id;
      deep_object_classname = class_name_option;
      deep_object_propname = prop_name_option;
      deep_object_items = deep_object_items;
    }

and deep_object_items items = List.map deep_object_item items
and deep_object_item = function
  | Object_type object_type -> Deep_object_type object_type
  | Object_name object_name -> Deep_object_name object_name
  | Object_vendor_binding vendor_item ->
    Deep_object_vendor_binding vendor_item
  | Object_array array_description ->
    Deep_object_array (deep_array_description array_description)
  | Object_item object_description ->
    Deep_object_item (deep_object_description object_description)
  | Object_binding binding -> Deep_object_binding (deep_binding binding)
;;

let deep_block_body_elements deep_system blis =
  match deep_block_array_system blis with
  | (ar_opt, sy_opt, obj_opt, blis) ->

    let deep_block_bindings = function
    | [] -> []
    | blis -> [ Deep_block_bindings blis ] in

    let bl_bindings =
      deep_block_bindings (deep_block_items blis) in

    match ar_opt, sy_opt, obj_opt with
    | Some bl_array, Some bl_system, Some bl_obj ->
      Deep_block_array (deep_array_description bl_array) ::
      Deep_block_system (deep_system bl_system) ::
      Deep_block_object (deep_object_description bl_obj) ::
      bl_bindings
    | Some bl_array, Some bl_system, None ->
      Deep_block_array (deep_array_description bl_array) ::
      Deep_block_system (deep_system bl_system) ::
      bl_bindings
    | Some bl_array, None, Some bl_obj ->
      Deep_block_array (deep_array_description bl_array) ::
      Deep_block_object (deep_object_description bl_obj) ::
      bl_bindings
    | Some bl_array, None, None ->
      Deep_block_array (deep_array_description bl_array) :: bl_bindings
    | None, Some bl_system, Some bl_obj ->
      Deep_block_system (deep_system bl_system) ::
      Deep_block_object (deep_object_description bl_obj) ::
      bl_bindings
    | None, Some bl_system, None ->
      Deep_block_system (deep_system bl_system) :: bl_bindings
    | None, None, Some bl_obj ->
      Deep_block_object (deep_object_description bl_obj) ::
      bl_bindings
    | None, None, None -> bl_bindings
;;

let deep_block_fields blis =
  match deep_block_type_name blis with
  | (Some bl_type, Some bl_name,
     bl_sid_opt, src_ty_opt, src_bl_opt, blis) ->
    (bl_type, bl_name, bl_sid_opt, src_ty_opt, src_bl_opt, blis)
  | (None, _, _, _, _, _) ->
     deep_ast_error "missing block type"
  | (_, None, _, _, _, _) ->
     deep_ast_error "missing block name"
;;

let deep_block_source_block src_ty_opt src_bl_opt blis =
  match src_ty_opt, src_bl_opt with
  | (Some src_ty, Some src_bl) ->
    (src_ty, src_bl, blis)
  | (None, _) ->
     deep_ast_error "missing source block type"
  | (_, None) ->
     deep_ast_error "missing source block path"
;;

let deep_block deep_system (Block blis) =
  let (bl_type, bl_name, bl_sid, src_ty_opt, src_bl_opt, blis) =
    deep_block_fields blis in
  if bl_type = Reference then
    let (bl_src_type, bl_src_block, blis) =
      deep_block_source_block src_ty_opt src_bl_opt blis in
    let bl_body_elements = deep_block_body_elements deep_system blis in
    Deep_block_reference {
      deep_block_ref_name = bl_name;
      deep_block_ref_sid = bl_sid;
      deep_block_ref_source_type = bl_src_type;
      deep_block_ref_source_block = bl_src_block;
      deep_block_ref_body = bl_body_elements;
    } else
  if bl_type = S_Function then
    let (bl_src_type, bl_src_block, blis) =
      let src_ty_opt =
         match src_ty_opt with
         | None -> Some "Simulink"
         | opt -> opt in
      let src_bl_opt =
        match src_bl_opt with
        | None -> Some ""
        | opt -> opt in
      deep_block_source_block src_ty_opt src_bl_opt blis in
    let bl_body_elements = deep_block_body_elements deep_system blis in
    Deep_block_reference {
      deep_block_ref_name = bl_name;
      deep_block_ref_sid = bl_sid;
      deep_block_ref_source_type = bl_src_type;
      deep_block_ref_source_block = bl_src_block;
      deep_block_ref_body = bl_body_elements;
    } else
  let bl_body_elements = deep_block_body_elements deep_system blis in
  Deep_block_regular {
    deep_block_reg_name = bl_name;
    deep_block_reg_sid = bl_sid;
    deep_block_reg_type = bl_type;
    deep_block_reg_body = bl_body_elements;
  }
;;

let deep_annotation_fields ais =

  let rec loop name_opt sid_opt pos_opt z_opt fis facs accu = function
  | [] ->
    (name_opt, sid_opt, pos_opt,
     List.rev fis, List.rev facs, List.rev accu)
  | ai :: ais ->
    match ai with
    | Annotation_name name ->
      if name_opt = None then
        loop (Some name) sid_opt pos_opt z_opt fis facs accu ais
      else deep_ast_error "multiple annotation name definition"
    | Annotation_sid sid ->
      if sid_opt = None then
        loop name_opt (Some sid) pos_opt z_opt fis facs accu ais
      else deep_ast_error "multiple annotation sid definition"
    | Annotation_tag _tag ->
        loop name_opt sid_opt pos_opt z_opt fis facs accu ais
    | Annotation_position pos ->
      if pos_opt = None then
        loop name_opt sid_opt
          (Some (deep_annotation_position pos)) z_opt fis facs accu ais
      else deep_ast_error "multiple annotation position definition"
    | Annotation_zorder z ->
      if z_opt = None then
        loop name_opt sid_opt pos_opt
          (Some (deep_zorder z)) fis facs accu ais
      else deep_ast_error "multiple annotation zorder definition"
    | Annotation_graphical_default annotation_graphical_default ->
      match annotation_graphical_default with
      | Horizontal_alignment _
      | Interpreter _
      | Text_as_click_cb _
      | Tex_mode _
      | Vertical_alignment _
      | Click_fcn _ ->
        loop name_opt sid_opt pos_opt z_opt
          fis facs (annotation_graphical_default :: accu) ais
      | Font_and_color fac ->
        begin match fac with
        | Font_item fit ->
          loop name_opt sid_opt pos_opt z_opt
            (fit :: fis) facs accu ais
        | Background _ | Drop_shadow _ | Foreground _ ->
          loop name_opt sid_opt pos_opt z_opt
            fis (fac :: facs) accu ais
        end in

  loop None None None None [] [] [] ais
;;

let deep_annotation_graphical_default annotation_graphical_default =
  match annotation_graphical_default with
  | Horizontal_alignment _
  | Interpreter _
  | Text_as_click_cb _
  | Tex_mode _
  | Vertical_alignment _
  | Click_fcn _ as ad -> ad
  | Font_and_color _ ->
    deep_ast_error "spurious font and color annotation default"
;;

let deep_annotations annotations =
  let rec loop accu = function
    | [] -> List.rev accu
    | (Annotation ais) :: annotations ->
      match deep_annotation_fields ais with
      | (None, _, _, _, _, _)
      | (Some "", _, _, _, _, _) ->
        Say.warning "an annotation without text was dropped";
        loop accu annotations
      | (_, _, None, _, _, _) ->
        deep_ast_error "annotation position was missing"
      | (Some name, None, Some position, fis, facs, ads)
      | (Some name, Some _, Some position, fis, facs, ads) ->
        let deep_annotation =
          {
            deep_annotation_name = name;
            deep_annotation_position = position;
            deep_annotation_font = deep_font_of_font_items fis;
            deep_annotation_graphical =
              List.map deep_font_and_color facs;
            deep_annotation_graphical_defaults =
              List.map deep_annotation_graphical_default ads;
          } in
        loop (deep_annotation :: accu) annotations in
  loop [] annotations
;;

let rec deep_branch_body lis =

  let rec loop conn_opt accu = function
  | [] -> (conn_opt, accu)
  | li :: lis ->
    match li with
    | Branch_type connect_type ->
      if conn_opt <> None then
        deep_ast_error "multiple connection types in branch" else
      loop (Some connect_type) accu lis
    | Branch_labels labels ->
      loop conn_opt { accu with deep_branch_labels = Some labels; } lis
    | Branch_points points ->
      loop conn_opt {
        accu with
        deep_branch_points = Some (deep_points points);
      } lis
    | Branch_source (Source connector) ->
      if accu.deep_branch_source <> None then
        deep_ast_error "multiple source in branch" else
      loop conn_opt { accu with deep_branch_source = Some connector; } lis
    | Branch_target target ->
      begin match target with
      | Target_destination (Destination connector) ->
        if accu.deep_branch_destination <> None then
          deep_ast_error "multiple destination in branch" else
        loop conn_opt {
          accu with
          deep_branch_destination = Some connector;
        } lis
      | Target_branch branch ->
        loop conn_opt {
          accu with
          deep_branch_branches =
            deep_branch branch :: accu.deep_branch_branches;
        } lis
      end in

  loop None
   {
      deep_branch_source = None;
      deep_branch_destination = None;
      deep_branch_branches = [];
      deep_branch_labels = None;
      deep_branch_points = None;
    } lis

and deep_branch (Branch lis) =
  let (conn_opt, branch_body) = deep_branch_body lis in

  match conn_opt with
  | Some connect_type ->
    Deep_branch_connection (connect_type, branch_body)
  | None ->
    Deep_branch_directed branch_body
;;

(* Separate line fields into line font items and other line items *)
let deep_line_body lis =

  let rec loop conn_opt fis accu = function
  | [] -> (conn_opt, fis, accu)
  | li :: lis ->
    match li with
    | Line_type Connection ->
      loop (Some Connection) fis accu lis
    | Line_name name ->
      loop conn_opt fis { accu with deep_line_name = Some name; } lis
    | Line_labels labels ->
      loop conn_opt fis { accu with deep_line_labels = Some labels; } lis
    | Line_points points ->
      loop conn_opt fis {
        accu with
        deep_line_points = Some (deep_points points);
      } lis
    | Line_source (Source connector) ->
      if accu.deep_line_source <> None then
        deep_ast_error "multiple source in line" else
      loop conn_opt fis {
        accu with
        deep_line_source = Some connector;
      } lis
    | Line_target target ->
      begin match target with
      | Target_destination (Destination connector) ->
        if accu.deep_line_destination <> None then
          deep_ast_error "multiple destination in line" else
        loop conn_opt fis {
          accu with
          deep_line_destination = Some connector;
        } lis
      | Target_branch branch ->
        loop conn_opt fis {
          accu with
          deep_line_branches =
            deep_branch branch :: accu.deep_line_branches;
        } lis
      end
    | Line_graphical_default (Line_font_item font_item) ->
      loop conn_opt (font_item :: fis) accu lis in

  loop None [] {
    deep_line_font = None;
    deep_line_source = None;
    deep_line_destination = None;
    deep_line_branches = [];
    deep_line_name = None;
    deep_line_labels = None;
    deep_line_points = None;
  } lis
;;

let deep_line (Line lis) =
  let (conn_opt, fis, line_body) = deep_line_body lis in
  let fopt =
    if fis = [] then None else Some (deep_font_of_font_items fis) in
  let deep_line_body =
    { line_body with deep_line_font = fopt; } in

  match conn_opt with
  | Some Connection ->
    Deep_line_connection deep_line_body
  | None ->
    Deep_line_directed deep_line_body
;;

let deep_lines lines =
  List.map deep_line lines
;;

let deep_location = deep_position;;

(** {6 Systems} *)

let rec deep_system ss =
  match ss with
  | {
     system_name = system_name;
     system_location = system_location;
     system_bindings = bindings;
     system_blocks = blocks;
     system_lines = lines;
     system_annotations = annotations;
    } ->
    {
     deep_system_name = system_name;
     deep_system_location = deep_location system_location;
     deep_system_bindings = deep_bindings bindings;
     deep_system_blocks = List.map (deep_block deep_system) blocks;
     deep_system_lines = deep_lines lines;
     deep_system_annotations = deep_annotations annotations;
    }
;;

(** {6 Models} *)

let deep_block_parameter_defaults
    { block_type = bl_type;
      parameter_defaults = bindings; } =
  {
   deep_block_type = bl_type;
   deep_parameter_defaults =
     List.map deep_binding bindings;
  }
;;

let default_deep_block_parameter_defaults bl_type =
  deep_block_parameter_defaults
    {
      block_type = bl_type;
      parameter_defaults = [];
    }
;;

let deep_line_graphical_defaults lfits =
  let fits = List.map (function Line_font_item fit -> fit) lfits in
  deep_font_of_font_items fits
;;

let deep_mask_graphical_defaults = List.map deep_binding;;
let deep_mask_parameter_defaults = List.map deep_binding;;

let deep_annotation_graphical_defaults ads =

  let rec loop fis accu ads =
    match ads with
    | [] ->
      let font = deep_font_of_font_items fis in
      Font_and_color (Deep_font font) :: accu
    | ad :: ads ->
      match ad with
      | Horizontal_alignment _
      | Interpreter _
      | Text_as_click_cb _
      | Tex_mode _
      | Vertical_alignment _
      | Click_fcn _ as annotation_graphical_default ->
        loop fis (annotation_graphical_default :: accu) ads
      | Font_and_color fc ->
        begin match fc with
        | Font_item fitem ->
          loop (fitem :: fis) accu ads
        | Background _ | Drop_shadow _ | Foreground _ ->
          loop fis (Font_and_color (deep_font_and_color fc) :: accu) ads
        end in
  loop [] [] ads

;;

let deep_simulink_code wsv =
  match deep_simple_model_value wsv with
  | Deep_string s -> s
  | Deep_bool _
  | Deep_float _
  | Deep_int _
  | Deep_matrix _
  | Deep_vector _
  | Deep_bindings _
  | Deep_ident _ ->
    deep_ast_error (
      Printf.sprintf
        "wrong workspace specification, \
         code item should be a string")
;;

let deep_workspace_section wss =
  match wss with
  | None -> []
  | Some [
      Wsdatasource_item wsd;
      Wsmcode_item wsv;
    ] ->
    let dwsc = Code_source_string (deep_simulink_code wsv) in
    let dcw =  {
        workspace_data_source = Some wsd;
        workspace_code_source = dwsc;
      } in
    [ Deep_code_workspace dcw ]

  | Some [
      Wsdatasource_item wsd;
      Wssourcefilename_item wssfn;
    ] ->
    let dcw =  {
        workspace_data_source = Some wsd;
        workspace_code_source = Code_source_file wssfn;
      } in
    [ Deep_code_workspace dcw ]

  | Some [
      Wsdatasource_item _;
      (Wsdatasource_item _ | Wsmatfilename_item _ | Wsmdlfiledata_item _);
    ] ->
    deep_ast_error (
       Printf.sprintf
         "wrong workspace specification, \
         looking for a code item as second element")
  | Some [
      Wsmatfilename_item wsfn;
      wfd;
    ] ->
    let dwfd =
      match wfd with
      | Wsdatasource_item _ ->
        deep_ast_error (
           Printf.sprintf
             "wrong workspace specification, \
              looking for a file data item, \
              found a source data item")
      | Wsmatfilename_item s ->
        deep_ast_error (
           Printf.sprintf
             "wrong workspace data specification, \
              duplicated file name item %S" s)
      | Wssourcefilename_item s ->
        deep_ast_error (
           Printf.sprintf
             "wrong workspace data specification, \
              duplicated source file name item %S" s)
      | Wsmcode_item _ ->
        deep_ast_error (
           Printf.sprintf
             "wrong workspace specification, \
              looking for a file data item, \
              found a code data item")
      | Wsmdlfiledata_item s -> s in

    let dwsf = {
      workspace_file_data = dwfd;
      workspace_mat_file_name = Some wsfn;
    } in
    [ Deep_file_data_workspace dwsf ]

  | Some [
      Wsmcode_item wsv;
      Wsmdlfiledata_item s; ] ->
    let dwsf = {
      workspace_file_data = s;
      workspace_mat_file_name = None;
    } in
    let dwsc = Code_source_string (deep_simulink_code wsv) in
    let dcw = {
     workspace_data_source = None;
     workspace_code_source = dwsc;
    } in
    [ Deep_file_data_workspace dwsf;
      Deep_code_workspace dcw; ]
  | Some [
      (Wsmcode_item _ | Wsmdlfiledata_item _);
      (Wsdatasource_item _ |
       Wsmatfilename_item _ | Wssourcefilename_item _ |
       Wsmcode_item _ | Wsmdlfiledata_item _);
    ] ->
    deep_ast_error (
      Printf.sprintf
        "wrong workspace specification, \
         the first element is not a file name or a data item")

  | Some [ Wsdatasource_item _; ] ->
      Say.warning "Truncated workspace specification without code was ignored";
      []
  | Some [
      Wsmcode_item wsv;
    ] ->
    let dwsc = Code_source_string (deep_simulink_code wsv) in
    let dcw = {
     workspace_data_source = None;
     workspace_code_source = dwsc;
    } in
    [ Deep_code_workspace dcw; ]


  | Some [
      (Wsmatfilename_item _ | Wssourcefilename_item _);
    ] ->
    deep_ast_error (
      Printf.sprintf
        "wrong workspace specification, \
         a single item specification should be a file data item")

  | Some [
      Wsmdlfiledata_item wsf;
    ] ->

    let dwsf = {
      workspace_file_data = wsf;
      workspace_mat_file_name = None;
    } in
    [ Deep_file_data_workspace dwsf ]

  | Some (
      ([] |
       (Wsdatasource_item _ |
        Wsmatfilename_item _ | Wssourcefilename_item _ |
        Wsmcode_item _ | Wsmdlfiledata_item _) :: _)
       as l) ->
    deep_ast_error (
      Printf.sprintf
        "wrong workspace specification with \
         %d items (instead of 1 or 2)"
         (List.length l))
;;

let check_uniq_cs o v n =
  if o <> None
  then deep_ast_error (n ^ " duplicated in config set")
  else Some v
;;

let deep_items items =
  let rec loop acc = function
    | [] -> acc
    | (Vendor_object_id _ | Vendor_backupclass _ | Vendor_classname _ |
       Vendor_propname _) :: t ->
      loop acc t
    | Vendor_binding b :: t ->
      begin match b with
      | Array_binding b -> loop (deep_binding b :: acc) t
      | Array_name _ -> loop acc t
      | Array_vendor_configset (_, _) -> assert false
      | Array_vendor_binding _ -> assert false
      | Array_sub_array _ -> loop acc t
      | Array_custom_property _ -> assert false
      | Array_matstruct _ -> assert false
      | Array_object _ -> assert false
      end in
  loop [] items
;;

let deep_vendor_binding {
  vendor_name = _vendor_name;
  config_name = config_name;
  vendor_items = items; } =
  (config_name, deep_items items)
;;

let deep_component = function
  | Array_vendor_binding vendor_binding -> deep_vendor_binding vendor_binding
  | Array_name _ | Array_binding _ | Array_vendor_configset (_, _)
  | Array_sub_array _ | Array_custom_property _
  | Array_matstruct _ | Array_object _ -> assert false
;;

let get_o name = function
  | Some v -> v
  | None -> deep_ast_error (name ^ " required but not provided")
;;

let deep_config_set l =
  let rec loop (no, ido, acc_vb, cmp_o) = function
    | [] -> {
        deep_configuration_object_id = get_o "object id" ido;
        deep_configuration_vendor_bindings = acc_vb;
        deep_configuration_vendor_components =
          get_o "components array" cmp_o;
        deep_configuration_name = get_o "name of configset" no;
      }
    | (Vendor_propname _ | Vendor_classname _ |
       Vendor_backupclass _) as x :: t ->
      loop (no, ido, x :: acc_vb, cmp_o) t
    | Vendor_binding b as x :: t ->
      begin match b with
      | Array_name n ->
        loop (check_uniq_cs no n "name", ido, acc_vb, cmp_o) t
      | Array_sub_array {
          array_type = _;
          array_dimension = _;
          array_bindings = bdgs;
          array_propname = _;
        } ->
        let l = List.map deep_component bdgs in
        loop (no, ido, acc_vb, check_uniq_cs cmp_o l "components array") t
        | Array_binding _ | Array_vendor_binding _
        | Array_vendor_configset (_, _) | Array_custom_property _
        | Array_matstruct _ | Array_object _ ->
        loop (no, ido, x :: acc_vb, cmp_o) t
      end
    | Vendor_object_id i :: t ->
      loop (no, check_uniq_cs ido i "object id", acc_vb, cmp_o) t in
  loop (None, None, [], None) l
;;

let deep_model_configurations confs =
  let deep_model_configuration conf =
    let {
          array_type = _;
          array_dimension = _;
          array_bindings = bdgs;
          array_propname = _;
        } = conf in
    let fold_cf_set l = function
      | Array_vendor_configset (_vn, vi) ->
        deep_config_set vi :: l
      | Array_name _ | Array_binding _
      | Array_vendor_binding _ | Array_sub_array _
      | Array_custom_property _
      | Array_matstruct _ | Array_object _ -> l in
    List.fold_left fold_cf_set [] bdgs in

  match confs with
  | [] -> []
  | [ conf ] -> deep_model_configuration conf
  | _conf :: _confs ->
    deep_ast_error "more than one configuration set_section in model"
;;

let separate_configuration_parameters csp =
  let rec loop gr_params vendor_bindings obindings bindings = function
  | [] -> (gr_params, vendor_bindings, obindings, bindings)
  | Configuration_graphical_interface graphical_interface_items :: t ->
    loop (graphical_interface_items @ gr_params)
         vendor_bindings obindings bindings t
  | Configuration_binding {
      Binding.bound_ident = id; bound_value = v;
    } :: t ->
    loop gr_params vendor_bindings obindings
      ((id, deep_simple_model_value v) :: bindings) t
  | Configuration_vendor_binding bdg :: t ->
    loop gr_params (bdg :: vendor_bindings) obindings bindings t
  | Configuration_object bdg :: t ->
    loop gr_params vendor_bindings (bdg :: obindings) bindings t in

  loop [] [] [] [] csp
;;

let deep_model_body = function
  {
   model_name = name;
   configuration_set_parameters = csp;
   model_configurations = mcs;
   model_configuration_set_section = mcss;
   workspace_section = wss;
   block_graphical_defaults_section = bds;
   block_parameter_defaults_section = bpd;
   annotation_graphical_defaults_section = ads;
   line_graphical_defaults_section = lds;
   mask_graphical_defaults_section = mds;
   mask_parameter_defaults_section = mpd;
   system_section = ss;
  } ->

  let dmcs = deep_model_configurations mcs in
  let gr_params, vendor_bindings, object_bindings, bindings =
    separate_configuration_parameters csp in
  let dmc_section =
    {
     deep_graphical_parameters = gr_params;
     deep_configuration_bindings = Hash_table.of_bindings bindings;
     deep_vendor_bindings = vendor_bindings;
     deep_object_bindings = object_bindings;
     deep_model_configurations = dmcs;
     deep_model_configuration_set_section = mcss;
    } in
  let dmd =
    {
     deep_model_block_graphical_defaults =
       deep_model_block_graphical_defaults bds;
     deep_model_block_parameter_defaults =
       List.map deep_block_parameter_defaults bpd;
     deep_model_annotation_graphical_defaults =
       deep_annotation_graphical_defaults ads;
     deep_model_line_graphical_defaults =
       deep_line_graphical_defaults lds;
     deep_model_mask_graphical_defaults =
       deep_mask_graphical_defaults mds;
     deep_model_mask_parameter_defaults =
       deep_mask_parameter_defaults mpd;
    } in
  let ds = deep_system ss in
  let dwss = deep_workspace_section wss in
  {
   deep_model_name = name;
   deep_model_configuration_section = dmc_section;
   deep_model_workspace = dwss;
   deep_model_defaults = dmd;
   deep_model_system = ds;
  }
;;

let deep_matdata_sections { matdata_num_records = n; matdata_records = l; } =
  if n = List.length l then l else
  deep_ast_error "inconsistent Matdata section"
;;

let deep_stateflow_sections sf = sf;;

let deep_model m l_s =
  let rec loop accu_md accu_sf = function
    | [] ->
      {
       deep_model_body = deep_model_body m;
       deep_model_matdata = accu_md;
       deep_model_stateflow = accu_sf;
      }
    | Implementation_library _m :: _ ->
      deep_ast_error "forbidden extraneous Library section"
    | Implementation_matdata md :: l_s ->
      loop
        (List.rev_append (deep_matdata_sections md) accu_md)
        accu_sf l_s
    | Implementation_model _m :: _ ->
      deep_ast_error "forbidden extraneous Model section"
    | Implementation_stateflow sf :: l_s ->
      loop accu_md
        (List.rev_append (deep_stateflow_sections sf) accu_sf)
        l_s in
  loop [] [] l_s
;;

let deep_library = deep_model;;

(** Interfaces *)

(** {6 Block interfaces} *)

let deep_block_interface_parameter_type = function
  | "boolean" -> Parameter_type_bool
  | "string" -> Parameter_type_string
  | "enum" -> Parameter_type_enum
  | "matrix"  -> Parameter_type_matrix
  | "list"  -> Parameter_type_list
  | "rectangle"  -> Parameter_type_rectangle
  | ty ->
    deep_ast_error
      (Printf.sprintf "unknown block interface parameter type %s" ty)
;;

let deep_block_interface_parameter bl_ip = {
   bl_ip with
   Binding.bound_value =
     deep_block_interface_parameter_type bl_ip.Binding.bound_value;
}
;;

let native_sub_system_src_type = Some "Virtual Subsystem"
and native_s_function_src_type = Some "Function-Call Generator"
(* To recognize the S-function and Sub-System simulink primitive block
   definition. *)
;;

let deep_block_interface_type ty = function
  | None -> deep_ast_error (Printf.sprintf "no BlockSourceType for %s" ty)
  | Some bl_src_type -> bl_src_type
;;

let deep_block_interface {
    block_interface_type = bl_type;
    block_interface_source_type = bl_src_type;
    block_interface_source_block = bl_src_blk;
    block_interface_ports_description = bl_ports_desc;
    block_interface_parameters = bl_ips;
  } =
  let bl_dips = List.map deep_block_interface_parameter bl_ips in
  if bl_type = SubSystem &&
     bl_src_type <> native_sub_system_src_type then
    Deep_block_interface_subsystem {
      deep_block_interface_type =
        deep_block_interface_type "SubSystem" bl_src_type;
      deep_block_interface_source_block = bl_src_blk;
      deep_block_interface_ports_description =
        deep_ports_description bl_ports_desc;
      deep_block_interface_parameters = bl_dips;
    } else
  if bl_type = S_Function && bl_src_type <> native_s_function_src_type then
    Deep_block_interface_s_function {
      deep_block_interface_type =
        deep_block_interface_type "S-Function" bl_src_type;
      deep_block_interface_source_block = bl_src_blk;
      deep_block_interface_ports_description =
        deep_ports_description bl_ports_desc;
      deep_block_interface_parameters = bl_dips;
    }
  else
    Deep_block_interface_simulink {
      deep_block_interface_type = bl_type;
      deep_block_interface_source_block = bl_src_blk;
      deep_block_interface_ports_description =
        deep_ports_description bl_ports_desc;
      deep_block_interface_parameters = bl_dips;
    }
;;

(** {6 Interface files} *)

let deep_interface_section = function
  | { interface_name = iname;
      block_interfaces = bis; } ->
    { deep_interface_name = iname;
      deep_block_interfaces = List.map deep_block_interface bis; }
;;

let deep_sections = function
  | [] -> deep_ast_error "empty model"
  | Implementation_model m :: l_s ->
    Deep_implementation_model (deep_model m l_s)
  | Implementation_library m :: l_s ->
    Deep_implementation_library (deep_library m l_s)
  | Implementation_matdata _m :: _ ->
    deep_ast_error "forbidden toplevel MatData section"
  | Implementation_stateflow _s :: _ ->
    deep_ast_error "forbidden toplevel Stateflow section"
;;

let mdl_file_to_deep_ast = function
  | Mdl_ast.Implementation sections ->
    Deep_implementation (deep_sections sections)
  | Mdl_ast.Interface interface_section ->
    Deep_interface (deep_interface_section interface_section)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
