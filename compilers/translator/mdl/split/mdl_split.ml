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

(* From explicit syntax with Simulink-style lines to
   splitting blocks witnh Scicos-style lines. *)

open Mdl_ast
open Mdl_deep_ast
open Mdl_basics_explicit_ast
open Mdl_implementation_explicit_ast;;

type body_kind =
  | Model
  | Library
;;

let split_error s =
  Say.fatal_error (Printf.sprintf "Mdl_split: %s" s)
;;

let split_warning s =
  Say.warning (Printf.sprintf "Mdl_split: %s" s)
;;

let split_block_type = Explicit_block_source_type "Split";;

let dummy_explicit_font = {
  Mdl_basics_explicit_ast.
  explicit_font_name = "Helvetica";
  explicit_font_angle = Angle_oblique;
  explicit_font_size = 12;
  explicit_font_weight = Weight_bold;
}
;;

let get_split_gen split_block_name n =

  let split_color = Deep_black
  and split_ports_desc =
    Mdl_ast_to_deep_ast.default_deep_ports_description 1 n
  and dummy_position = {
    xmin = 0;
    ymin = 0;
    xmax = 0;
    ymax = 0;
  } in

  let split_block_graphical = {
    Mdl_implementation_explicit_ast.
    explicit_block_name = split_block_name;
    explicit_block_background_color = split_color;
    explicit_block_foreground_color = split_color;
    explicit_block_mirror = true;
    explicit_block_ports = [];
    explicit_block_ports_description = split_ports_desc;
    explicit_block_position = dummy_position;
    explicit_block_rotation = 0;
    explicit_block_show_name = false;
    explicit_block_treat_as_atomic_unit = None;
  } in

  let split_block_optional_graphical = {
    Mdl_implementation_explicit_ast.
    explicit_block_drop_shadow = None;
    explicit_block_font = dummy_explicit_font;
    explicit_block_name_placement = None;
    explicit_block_sid = None;
    explicit_block_state = None;
    explicit_block_tag = None;
  } in

  let split_binding_table = Hashtbl.create 1 in

  let split_block_bindings = {
    Mdl_implementation_explicit_ast.
    explicit_block_parameters = split_binding_table;
    explicit_block_specific_binding_table = split_binding_table;
    explicit_block_graphical = split_block_graphical;
    explicit_block_optional_graphical = split_block_optional_graphical;
  } in

  let split_block_body = {
      explicit_block_bindings = split_block_bindings;
      explicit_block_array = None;
      explicit_block_system = None;
  } in

  let split_block = {
    Mdl_implementation_explicit_ast.
    explicit_block_ref_name = split_block_name;
    explicit_block_ref_sid = None;
    explicit_block_ref_type = split_block_type;
    explicit_block_ref_source_block = "";
    explicit_block_ref_body = split_block_body;
    explicit_block_ref_known = true;
  } in

  Explicit_block_reference split_block
;;

let get_split i n =
 let split_block_name = Printf.sprintf "_S_p_l_i_t_%d" i in
 i + 1, split_block_name, get_split_gen split_block_name n
;;

let get_split_shadow block_name = get_split_gen block_name 2
;;

(** {3 Explicitation of all lines/branches into lines/split_blocks} *)

let flatten_line_connection i accu blks explicit_line =
  match explicit_line with
  | Explicit_line_connection _explicit_line_body ->
    i, accu, blks
    (* Case no branches *)
  | Explicit_line_directed _explicit_line_body ->
    split_error "Line directed encountered when a connection was expected"
;;

let make_connector name n = {
    connector_block = name;
    connector_port = Port_number n;
}
;;

let rec flatten_line_directed i accu blks explicit_line =
  match explicit_line with
  | Explicit_line_connection _explicit_line_body ->
    split_error "Line connection to flatten"
    (* Case no branches *)
  | Explicit_line_directed {
      explicit_line_branches = [];
      _;
    } ->
    (* Simply add the line to the resulting lines *)
    i, (explicit_line :: accu), blks

    (* Case branches *)
  | Explicit_line_directed ({
      explicit_line_branches = branches;
      _;
    } as explicit_line_body) ->
    let n = List.length branches in
    let i, split_name, split = get_split i n in
    (* Destination of the line is the new split *)
    let line =
      Explicit_line_directed
        { explicit_line_body with
          explicit_line_destination = Some (make_connector split_name 1);
          explicit_line_branches = [];
        } in

    (* Add the new line to the resulting lines *)
    let accu = line :: accu in
    (* Add the split block to the resulting blocks *)
    let blks = split :: blks in
    (* Cumulate new lines and blocks for all the branches *)
    flatten_branches_directed i accu blks split_name branches

and flatten_branches_directed i accu blks split_name branches =

  let rec loop n i accu blks branches =
    match branches with
    | [] -> i, accu, blks
    | Deep_branch_connection (_connect_type, _deep_branch_body) :: _ ->
      split_error "Directed lines cannot lead to connection branches"
    | Deep_branch_directed deep_branch_body :: branches ->
      begin match deep_branch_body with
      | {
          deep_branch_source = None;
          deep_branch_destination = Some dst_conn;
          deep_branch_branches = [];
          deep_branch_labels = labels_opt;
          deep_branch_points = points_opt;
        } ->
        let line =
          Explicit_line_directed
            {
              explicit_line_font = dummy_explicit_font;
              explicit_line_source = make_connector split_name n;
              explicit_line_name = None;
              explicit_line_labels = labels_opt;
              explicit_line_points = points_opt;
              explicit_line_destination = Some dst_conn;
              explicit_line_branches = [];
            } in
        let i, accu, blks = flatten_line_directed i accu blks line in
        loop (n + 1) i accu blks branches
      | {
          deep_branch_source = None;
          deep_branch_destination = Some dst_conn;
          deep_branch_branches = _branches_n;
          deep_branch_labels = _labels_opt;
          deep_branch_points = _points_opt;
        } ->
        split_error (
          Printf.sprintf
            "explicit branch with both destination (%S) and branches"
            dst_conn.connector_block)

      | {
          deep_branch_source = Some src_conn;
          deep_branch_destination = _dst_conn;
          deep_branch_branches = _branches_n;
          deep_branch_labels = _labels_opt;
          deep_branch_points = _points_opt;
        } ->
        split_error (
          Printf.sprintf "explicit branch with a source connector (%S)"
            src_conn.connector_block)
      | {
          deep_branch_source = None;
          deep_branch_destination = None;
          deep_branch_branches = [];
          deep_branch_labels = _labels_opt;
          deep_branch_points = _points_opt;
        } ->
        split_warning "explicit branch without destination";
        loop n i accu blks branches
      | {
          deep_branch_source = None;
          deep_branch_destination = None;
          deep_branch_branches = branches_n;
          deep_branch_labels = labels_opt;
          deep_branch_points = points_opt;
        } ->
        let line =
          Explicit_line_directed
            {
              explicit_line_font = dummy_explicit_font;
              explicit_line_source = make_connector split_name n;
              explicit_line_name = None;
              explicit_line_labels = labels_opt;
              explicit_line_points = points_opt;
              explicit_line_destination = None;
              explicit_line_branches = branches_n;
            } in
        let i, accu, blks = flatten_line_directed i accu blks line in
        loop (n + 1) i accu blks branches
      end in

  loop 1 i accu blks branches
;;

let (split_lines as _rm_branches) = fun lines blks ->

  let rec loop i accu blks = function
  | [] -> List.rev accu, blks
  | line :: lines ->
    let i, accu, blks =
      match line with
      | Explicit_line_connection _explicit_line_body ->
        flatten_line_connection i accu blks line
      | Explicit_line_directed _explicit_line_body ->
        flatten_line_directed i accu blks line in
    loop i accu blks lines in

  loop 0 [] blks lines
;;

let get_inport_port_value block_name explicit_block_bindings =
  try
    let bdg =
      Hashtbl.find
        explicit_block_bindings.explicit_block_parameters "Port" in
    bdg.Binding.bound_value
  with
  | Not_found ->
    split_error (Printf.sprintf
      "No Port value in Inport (shadow) %s block bindings"
      block_name)
;;

let has_input_port block_num blk =
  match blk with
  | Explicit_block_regular
      {
         explicit_block_reg_name = block_name;
         explicit_block_reg_type = bt;
         explicit_block_reg_body = {
           explicit_block_bindings = explicit_block_bindings;
           _;
         };
         _
      } when bt = Explicit_block_type Mdl_block_types.Inport ->
    get_inport_port_value block_name explicit_block_bindings = block_num
  | Explicit_block_reference _explicit_block_reference -> false
  | Explicit_block_regular _explicit_block_regular -> false
;;

let change_to_split inport_block_name inport_shadow_block_name lines =
  let inport_split = get_split_shadow inport_shadow_block_name in
  let lines_from_inport_block =
    List.map (fun line ->
      match line with
      | Explicit_line_directed ({
          explicit_line_source = {
            Mdl_ast.connector_block = block_name;
            Mdl_ast.connector_port = _;
          };
          _;
        } as explicit_line_body) ->
        if block_name = inport_block_name then
          Explicit_line_directed
            { explicit_line_body with
              explicit_line_source = make_connector inport_shadow_block_name 2;
            }
        else line
      | Explicit_line_connection _ -> line)
    lines in
  let line =
    Explicit_line_directed {
      explicit_line_font = dummy_explicit_font;
      explicit_line_source =
        make_connector inport_block_name 1;
      explicit_line_destination =
        Some (make_connector inport_shadow_block_name 1);
      explicit_line_branches = [];
      explicit_line_name = None;
      explicit_line_labels = None;
      explicit_line_points = None;
  } in
  let lines = line :: lines_from_inport_block in
  lines, inport_split
;;

let get_block_regular_name blk =
  match blk with
  | Explicit_block_regular
      {
         explicit_block_reg_name = block_name;
         _
      } -> block_name
  | Explicit_block_reference _explicit_block_reference -> assert false
;;

let split_inport_shadow_block inport_shadow_block_name
    inport_shadow_block_bindings lines blocks =

  let inport_block =
    let block_num =
      get_inport_port_value
        inport_shadow_block_name inport_shadow_block_bindings in
    try
       List.find (fun blk -> has_input_port block_num blk) blocks with
    | Not_found ->
      split_error (Printf.sprintf
        "Inportshadow block %s contains reference to \
         non existent InputPort block with port number %s"
        inport_shadow_block_name "block_num") in

  let inport_block_name = get_block_regular_name inport_block in

  let lines, inport_split =
    change_to_split inport_block_name inport_shadow_block_name lines in

  lines, inport_split
;;

let split_inport_shadow lines blocks =

  let rec loop accu_blks lines blks =
    match blks with
    | [] -> lines, accu_blks
    | Explicit_block_regular {
         explicit_block_reg_name = inport_shadow_block_name;
         explicit_block_reg_type = bt;
         explicit_block_reg_body = {
           explicit_block_bindings = inport_shadow_block_bindings;
           _;
         };
         _
       } :: blks
       when bt = Explicit_block_type Mdl_block_types.InportShadow ->
      Say.debug (Printf.sprintf
        "Split: Block %s is an inport shadow block" inport_shadow_block_name);
      let lines, blk =
        split_inport_shadow_block
          inport_shadow_block_name inport_shadow_block_bindings
          lines blocks in
      loop (blk :: accu_blks) lines blks
   | (Explicit_block_reference _explicit_block_reference as blk) :: blks ->
     loop (blk :: accu_blks) lines blks
   | (Explicit_block_regular _ as blk) :: blks ->
     loop (blk :: accu_blks) lines blks in

  loop [] lines blocks
;;

let keep_all_connected_blocks explicit_lines explicit_blocks =
  let mean_blocks_by_system = Configuration.get_mean_blocks_by_system () in

  (* Build table name -> block *)
  let get_explicit_block, add_explicit_block =
    let map_names_explicit_blocks = Hashtbl.create mean_blocks_by_system in
    let get_explicit_block explicit_block_name =
      Hashtbl.find map_names_explicit_blocks explicit_block_name in
    let add_explicit_block block_name explicit_block =
      Hashtbl.add map_names_explicit_blocks block_name explicit_block in
    (get_explicit_block, add_explicit_block) in
  let get_explicit_block_name = function
    | Explicit_block_reference {
        explicit_block_ref_name = explicit_block_name;
        _;
      } -> explicit_block_name
    | Explicit_block_regular {
        explicit_block_reg_name = explicit_block_name;
        _;
      } -> explicit_block_name in
  let rec loop = function
    | [] -> ()
    | explicit_block :: explicit_blocks -> begin
        let explicit_block_name = get_explicit_block_name explicit_block in
          add_explicit_block explicit_block_name explicit_block;
          loop explicit_blocks
      end in
  loop explicit_blocks;

  (* Build the table of non orphan blocks *)
  (* using the previously built table name -> block *)
  let connected_explicit_blocks = Hashtbl.create mean_blocks_by_system in
  let add_connected_block_name block_name =
    if not (Hashtbl.mem connected_explicit_blocks block_name) then
      let explicit_block = get_explicit_block block_name in
      Hashtbl.add connected_explicit_blocks block_name explicit_block in
  let rec loop = function
    | [] -> ()
    | Explicit_line_connection {
        explicit_line_source = {
          connector_block = src_explicit_block_name;
          _;
        };
        explicit_line_destination = explicit_line_destination;
        _;
      } :: explicit_lines
    | Explicit_line_directed {
        explicit_line_source = {
          connector_block = src_explicit_block_name;
          _;
        };
        explicit_line_destination = explicit_line_destination;
        _;
      } :: explicit_lines ->
        add_connected_block_name src_explicit_block_name;
        begin match explicit_line_destination with
          | None -> ()
          | Some {
              connector_block = dst_explicit_block_name;
              _;
            } -> add_connected_block_name dst_explicit_block_name;
        end;
        loop explicit_lines in
  loop explicit_lines;

  (* Return the non orphan list of blocks *)
  (* Hash_table.values son_blocks *)
  (* todo: add debug when blocks are really stripped *)
  let out_blocks = Hash_table.values connected_explicit_blocks in
  let in_blocks_count = List.length explicit_blocks in
  let out_blocks_count = List.length out_blocks in
  let diff = in_blocks_count - out_blocks_count in
  if diff <> 0 then
    split_warning (Printf.sprintf
      "%d blocks has been removed." diff);
  out_blocks
;;

(* If there is only one block, we consider the block as connected, *)
(* and we don't remove it					   *)
let _keep_connected_blocks lines = function
  | [ _blk ] as blocks -> blocks
  | blks -> keep_all_connected_blocks lines blks
;;

let rec split_explicit_system body_kind = function
  | {
      explicit_system_name = _system_name;
      explicit_system_location = _system_location;
      explicit_system_bindings = _explicit_binding_table;
      explicit_system_blocks = explicit_blocks;
      explicit_system_lines = explicit_lines;
      explicit_system_annotations = _explicit_annotations;
    } as explicit_system ->

    let explicit_lines, explicit_blocks =
      split_lines explicit_lines explicit_blocks in
    let explicit_lines, explicit_blocks =
      split_inport_shadow explicit_lines explicit_blocks in

    (* let explicit_blocks = *)
    (*   match body_kind with *)
    (*   | Model -> keep_connected_blocks explicit_lines explicit_blocks *)
    (*   | Library -> explicit_blocks in *)

    let explicit_blocks =

      let rec loop accu = function
        | [] -> accu
        | blk :: blks ->
          let block =
            match blk with
            | Explicit_block_regular ({
                explicit_block_reg_name = _block_name;
                explicit_block_reg_sid = _explicit_sid_opt;
                explicit_block_reg_type = _Sub_system;
                explicit_block_reg_body = {
                  explicit_block_bindings = _explicit_block_bindings;
                  explicit_block_array = _explicit_array_opt;
                  explicit_block_system = Some sub_system;
                } as explicit_block_reg_body;
                explicit_block_reg_known = _known;
              } as explicit_block_body) ->
              let sub_system = split_explicit_system body_kind sub_system in
              Explicit_block_regular {
                explicit_block_body with
                explicit_block_reg_body = {
                  explicit_block_reg_body with
                  explicit_block_system = Some sub_system;
                };
              }
            | Explicit_block_regular {
                explicit_block_reg_body = {
                  explicit_block_system = None;
                  _;
                };
                _;
              } -> blk
            | Explicit_block_reference _explicit_block_reference -> blk in
          loop (block :: accu) blks in

      loop [] explicit_blocks in

    {
      explicit_system with
      explicit_system_blocks = explicit_blocks;
      explicit_system_lines = explicit_lines;
    }
;;

let split_explicit_model_body body_kind explicit_model_body =
  match explicit_model_body with
  | {
      explicit_model_name = _model_name;
      explicit_model_configuration = _explicit_model_configuration;
      explicit_model_workspace = _explicit_model_workspace_opt;
      explicit_model_system = explicit_system;
    } as explicit_model_body ->
    {
      explicit_model_body with
      explicit_model_system = split_explicit_system body_kind explicit_system;
    }
;;

let split_explicit_model body_kind = function
 | {
     explicit_model_body = explicit_model_body;
     explicit_matdata = _matdata_records;
     explicit_stateflow = _stateflow_section_items;
   } as model ->
   {
     model with
     explicit_model_body = split_explicit_model_body body_kind explicit_model_body;
   }
;;

let split_explicit_ast = function
  | Mdl_explicit_ast.Explicit_model explicit_model ->
    Mdl_explicit_ast.Explicit_model (split_explicit_model Model explicit_model)
  | Mdl_explicit_ast.Explicit_library explicit_model ->
    Mdl_explicit_ast.Explicit_model (split_explicit_model Library explicit_model)
  | Mdl_explicit_ast.Explicit_interface _explicit_interface_table as intf -> intf
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
