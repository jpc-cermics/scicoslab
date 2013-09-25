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

(** The set of instructions to generate Scicos schemes for Scioslab. *)

open Mdl_ast;;
open Mdl_deep_ast;;
open Instructions;;
open Concat_list;;

let scicoslab_string_nlt nl_translation =

  let correct_string accu s =

    let lim = String.length s - 1 in

    let rec loop i =
      if i <= lim then
        (begin
          match s.[i] with
          | '\"' -> Buffer.add_string accu "\"\""
          | '\'' -> Buffer.add_string accu "\'\'"
          | '\n' -> Buffer.add_string accu nl_translation
          | c -> Buffer.add_char accu c
         end;
         loop (i + 1)) in

      loop 0 in

  (fun s ->
   let accu = Buffer.create (String.length s + 2) in
   Buffer.add_char accu '\"';
   correct_string accu s;
   Buffer.add_char accu '\"';
   Buffer.contents accu)
;;

let scicoslab_string = scicoslab_string_nlt "\\n"
;;
let scicoslab_multi_string = scicoslab_string_nlt "\";\n\t\""
;;

type comment =
  | Commented
  | Not_commented
;;

(*
let comment_fmt fmt = function
  | Commented -> "//" ^^ fmt
  | Not_commented -> fmt
;;
*)

let translate_matlab_script script =
  let scicoslab_script =
    Say.debug
      (Printf.sprintf "M_to_scicoslab script <- \"%s\"" script);
    try M_to_scicoslab.translate_script script with
    | x ->
      Say.debug
          (Printf.sprintf "M_to_scicoslab failed for script: \"%s\"" script);
      raise x in
  Say.debug
      (Printf.sprintf "M_to_scicoslab script -> \"%s\"" scicoslab_script);
  scicoslab_script
;;

let translate_matlab_expression expression =
  let scicoslab_expression =
    Say.debug
      (Printf.sprintf "M_to_scicoslab expression <- \"%s\"" expression);
    try M_to_scicoslab.translate_expression expression with
    | x ->
      Say.debug
          (Printf.sprintf "M_to_scicoslab failed for expression: \"%s\""
             expression);
      raise x in
  Say.debug
      (Printf.sprintf "M_to_scicoslab expression -> \"%s\""
         scicoslab_expression);
  scicoslab_expression
;;

let translate_scicoslab_value = function
  | Sv v -> translate_matlab_expression v
  | Ss s -> s
;;

let print_scicoslab_value ppf v =
  Format.fprintf ppf "%s" (scicoslab_string (translate_scicoslab_value v))
;;

let print_matlab_script ppf script =
  Format.fprintf ppf "%s"
    (scicoslab_multi_string (translate_matlab_script script))
;;

let print_context ppf =

  let print_binding comment ppf (Si id, v) =
    match comment with
    | Not_commented ->
      Format.fprintf ppf "%s = %a" id print_scicoslab_value v
    | Commented ->
      let v =
        match v with
        | Sv v -> Ss v
        | Ss _ -> v in
      Format.fprintf ppf "%s"
        (scicoslab_string
           (Printf.sprintf "// %s = %s"
              id (scicoslab_string (translate_scicoslab_value v)))) in

  let pr_bindings comment =
    let pr_binding = print_binding comment in
    let rec loop ppf = function
      | [] -> ()
      | [ binding ] -> Format.fprintf ppf "%a" pr_binding binding
      | binding :: bindings ->
        Format.fprintf ppf "%a;@ %a"
          pr_binding binding
          loop bindings in
    loop in

  let print_bindings comment ppf bindings =
    let binding, bindings = bindings in
    Format.fprintf ppf "@[<v>[%a]@]"
      (pr_bindings comment)
      (binding :: bindings) in

  function
  | Context_code script -> print_matlab_script ppf script
  | Context_bindings bindings -> print_bindings Not_commented ppf bindings
  | Context_info bindings -> print_bindings Commented ppf bindings
;;

(******
let print_matlab_context ppf context =
  let print_binding ppf (Si id, Sv v) =
    let context_line =
      Format.sprintf "%s = %a" id print_scicoslab_value (Sv v) in
    Format.fprintf ppf "%a" print_scicoslab_value context_line in

  let rec pr_bindings ppf = function
    | [] -> ()
    | [ binding ] -> Format.fprintf ppf "%a" print_binding binding
    | binding :: bindings ->
      Format.fprintf ppf "%a;@ %a"
        print_binding binding pr_bindings bindings in

  let binding, bindings = context in
  Format.fprintf ppf "[%a]" pr_bindings (binding :: bindings)
;;
*)

(* TO FIX: should move in mdl_to_code ?
let load_source_file ppf fname =
  let fname =
    try Path.find fname with
    | Sys_error s ->
      Say.fatal_error
        (Printf.sprintf
           "unable to find companion file %S, system error %S"
           fname
           s) in
  M_to_scicoslab.print ppf fname 
;;
*)

let print_workspace ppf workspace =

  let print_workspace_item ppf wi =
    let workspace_line =
      match wi with
      | Deep_code_workspace {
          workspace_data_source = None;
          workspace_code_source = code;
        } ->
        begin match code with
        | Code_source_string code -> code
        | Code_source_file fname ->
          Printf.sprintf "load %S;" fname
        end
      | Deep_code_workspace {
          workspace_data_source = Some _fname;
          workspace_code_source = code;
        } ->
        begin match code with
        | Code_source_string code -> code
        | Code_source_file fname ->
          Printf.sprintf "load %S;" fname
        end
      | Deep_file_data_workspace {
          workspace_file_data = data_string;
          workspace_mat_file_name = None;
        } ->
        data_string
      | Deep_file_data_workspace {
          workspace_file_data = data_string;
          workspace_mat_file_name = Some _fname;
        } ->
        data_string in

    Format.fprintf ppf "%a" print_matlab_script workspace_line in

  let rec pr_workspace_items ppf = function
    | [] -> ()
    | [ workspace_item ] ->
      Format.fprintf ppf "%a" print_workspace_item workspace_item
    | workspace_item :: workspace_items ->
      Format.fprintf ppf "%a;@ %a"
        print_workspace_item workspace_item
        pr_workspace_items workspace_items in

  Format.fprintf ppf "@[<v>[%a]@]" pr_workspace_items workspace
;;

let print_scicoslab_bool ppf b =
  Format.fprintf ppf "%d" (if b then 1 else 0)
;;

let print_scicoslab_block_ident ppf = function
  | Sbi s -> Format.fprintf ppf "%s" s
;;

let print_scicoslab_block_tag_ident ppf = function
  | Sbti s -> Format.fprintf ppf "%s" s
;;

let print_scicoslab_diagram_ident ppf = function
  | Sdi s -> Format.fprintf ppf "%s" s
;;

let print_scicoslab_model_ident ppf = function
  | Smi s -> Format.fprintf ppf "%s" s
;;

let print_scicoslab_function_ident ppf = function
  | Sfi s -> Format.fprintf ppf "%s" s
;;

let print_scicoslab_ident ppf = function
  | Si s -> Format.fprintf ppf "%s" s
;;

let print_scicoslab_idents ppf scicoslab_idents =

  let rec loop ppf = function
  | [] -> ()
  | [ id ] -> Format.fprintf ppf "%a" print_scicoslab_ident id
  | id :: idents ->
    Format.fprintf ppf "%a,@ %a"
      print_scicoslab_ident id
      loop idents in

  Format.fprintf ppf "@[%a@]" loop scicoslab_idents
;;

let print_scicoslab_point ppf { sp_x = x; sp_y = y; } =
  Format.fprintf ppf "[%g, %g]" x y
;;

let print_scicoslab_size ppf { ss_w = w; ss_h = h; } =
  Format.fprintf ppf "[%g, %g]" w h
;;

let print_block_type ppf = function
  | Sbt s -> Format.fprintf ppf "%a" print_scicoslab_value (Ss s)
;;

let print_scicoslab_color ppf = function
  | Sc { red = r; green = g; blue = b; } ->
    Format.fprintf ppf "[%g, %g, %g]" r g b
;;

let print_scicoslab_port_value ppf = function
  | Port_trigger ->
    Format.fprintf ppf "%a" print_scicoslab_value (Ss "trigger")
  | Port_enable ->
    Format.fprintf ppf "%a" print_scicoslab_value (Ss "enable")
  | Port_state ->
    Format.fprintf ppf "%a" print_scicoslab_value (Ss "state")
  | Port_number natural ->
    Format.fprintf ppf "%a" print_scicoslab_value (Ss (string_of_int natural))
  | Port_ident ident ->
    Format.fprintf ppf "%a" print_scicoslab_value (Ss ident)
;;

let print_scicoslab_connector ppf (block_tag, port_value) =
  Format.fprintf ppf "[%a, %a]"
    print_scicoslab_block_tag_ident block_tag
    print_scicoslab_port_value port_value
;;

let print_scicoslab_connector_src ppf = function
  | Cs (block_tag, c) ->
    Format.fprintf ppf "%a"
      print_scicoslab_connector (block_tag, c.connector_port)
;;

let print_scicoslab_connector_dst ppf = function
  | Cd (block_tag, c) ->
    Format.fprintf ppf "%a"
      print_scicoslab_connector (block_tag, c.connector_port)
;;

let print_scicoslab_location ppf {
    sl_xmin = xmin; sl_ymin = ymin;
    sl_xmax = xmax; sl_ymax = ymax;
  } =
  Format.fprintf ppf "[%g, %g, %g, %g]" xmin ymin xmax ymax
;;

let print_scicoslab_block_parameters ppf scicos_block_parameters =
  let print_binding ppf (Si id, v) =
    Format.fprintf ppf "params.%s = %a"
      id print_scicoslab_value v in

  let rec pr_bindings ppf = function
    | [] -> ()
    | [ binding ] -> Format.fprintf ppf "%a" print_binding binding
    | binding :: bindings ->
      Format.fprintf ppf "%a;@ %a"
        print_binding binding pr_bindings bindings in

  let binding, bindings = scicos_block_parameters in
  Format.fprintf ppf "%a;" pr_bindings (binding :: bindings)
;;

let print_scicoslab_mask_parameters ppf mask_params =
  let print_binding ppf
      (Si id, _var_code, { param_prompt = prompt; param_value = v; }) =
(*    if id = "IntegratorMethod" || id = "IPadd" then*)
    Format.fprintf ppf "params.%s.value = %a;@ "
      id print_scicoslab_value v;
    Format.fprintf ppf "params.%s.prompt = %a"
      id print_scicoslab_value (Ss prompt) in

  let rec pr_bindings ppf = function
    | [] -> ()
    | [ binding ] -> Format.fprintf ppf "%a" print_binding binding
    | binding :: bindings ->
      Format.fprintf ppf "%a;@ %a"
        print_binding binding pr_bindings bindings in

  pr_bindings ppf mask_params
;;

let print_scicoslab_points ppf points =
  let print_point ppf { sp_x = x; sp_y = y; } =
    Format.fprintf ppf "%g, %g" x y in

  let rec pr_points ppf = function
    | [] -> ()
    | [ point ] -> Format.fprintf ppf "%a" print_point point
    | point :: points ->
      Format.fprintf ppf "%a; %a" print_point point pr_points points in

  Format.fprintf ppf "[%a]" pr_points points
;;

let print_scicos_simulation_parameters ppf
  {
    ssp_abs_tol = abs_tol;
    ssp_rel_tol = rel_tol;
    ssp_tim_tol = tim_tol;
    ssp_delta_t = delta_t;
    ssp_rt_scale = rt_scale;
    ssp_solver = solver;
    ssp_max_step = max_step;
  } =
  Format.fprintf ppf "[ %a; %a; %a; %a; %a; %a; %a ]"
    print_scicoslab_value (Sv abs_tol)
    print_scicoslab_value (Sv rel_tol)
    print_scicoslab_value (Sv tim_tol)
    print_scicoslab_value (Sv delta_t)
    print_scicoslab_value (Sv rt_scale)
    print_scicoslab_value (Sv solver)
    print_scicoslab_value (Sv max_step)
;;

let rec print_instruction ppf = function
  | Add_block (scsm_id, block_tag, block_id) ->
    Format.fprintf ppf "[%a, %a] = add_block (%a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_block_tag_ident block_tag
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_block_ident block_id;
  | Add_event_link (scsm_id, connector_src, connector_dst, points) ->
    Format.fprintf ppf "%a = add_event_link (%a, %a, %a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_connector_src connector_src
      print_scicoslab_connector_dst connector_dst
      print_scicoslab_points points
  | Add_explicit_link (scsm_id, connector_src, connector_dst, points) ->
    Format.fprintf ppf "%a = add_explicit_link (%a, %a, %a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_connector_src connector_src
      print_scicoslab_connector_dst connector_dst
      print_scicoslab_points points
(*
  | Define_context (sci, context) ->
    Format.fprintf ppf "%a = ...@       %a"
      print_scicoslab_ident sci
      print_context context
  | Define_workspace (sci, workspace) ->
    Format.fprintf ppf "%a = ...@       %a"
      print_scicoslab_ident sci
      print_workspace workspace
*)
  | Evaluate_model (mod_id, sci) ->
    Format.fprintf ppf "@ %a = evaluate_model (%a, %%scicos_context);@ "
      print_scicoslab_model_ident mod_id
      print_scicoslab_model_ident mod_id;
    Format.fprintf ppf "@ %a = %a"
      print_scicoslab_ident sci
      print_scicoslab_model_ident mod_id
  | Fill_super_block (block_id, scsm_id) ->
    Format.fprintf ppf "%a = fill_super_block (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_diagram_ident scsm_id
  | Instantiate_block (block_id, block_type) ->
    Format.fprintf ppf "%a = instantiate_block (%a)"
      print_scicoslab_block_ident block_id
      print_block_type block_type
  | Instantiate_super_block block_id ->
    Format.fprintf ppf "%a = instantiate_super_block ()"
      print_scicoslab_block_ident block_id
  | Instantiate_diagram scsm_id ->
    Format.fprintf ppf
      "%a = instantiate_diagram ()"
      print_scicoslab_diagram_ident scsm_id
  | Set_block_bg_color (block_id, scicos_color) ->
    Format.fprintf ppf "%a = set_block_bg_color (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_color scicos_color
  | Set_block_fg_color (block_id, scicos_color) ->
    Format.fprintf ppf "%a = set_block_fg_color (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_color scicos_color
  | Set_block_evtnin (block_id, natural) ->
    Format.fprintf ppf
      "%a = set_block_evtnin (%a, %d)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      natural
  | Set_block_evtnout (block_id, natural) ->
    Format.fprintf ppf
      "%a = set_block_evtnout (%a, %d)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      natural
  | Set_block_flip (block_id, bool) ->
    Format.fprintf ppf "%a = set_block_flip (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_bool bool
  | Set_block_icon (block_id, scicoslab_code) ->
    Format.fprintf ppf "%a = set_block_icon (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_value (Ss scicoslab_code)
  | Set_block_icon_text (block_id, text) ->
    Format.fprintf ppf "%a = set_block_icon_text (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_value (Ss text)
  | Set_block_ident (block_id, block_name) ->
    Format.fprintf ppf "%a = set_block_ident (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_value (Ss block_name)
  | Set_block_mask (block_id, mask) ->
    Format.fprintf ppf "params = struct();@     @[<v>%a@]@ "
      print_scicoslab_mask_parameters mask.mask_params;
    Format.fprintf ppf "%a = set_block_mask (%a, params, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_value (Ss mask.mask_title)
  | Set_block_nin (block_id, natural) ->
    Format.fprintf ppf "%a = set_block_nin (%a, %d)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      natural
  | Set_block_nout (block_id, natural) ->
    Format.fprintf ppf "%a = set_block_nout (%a, %d)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      natural
  | Set_block_origin (block_id, scicos_point) ->
    Format.fprintf ppf "%a = set_block_origin (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_point scicos_point
  | Set_block_parameters (block_id, scicos_block_parameters) ->
    Format.fprintf ppf "params = struct();@     @[<v>%a@]@ "
      print_scicoslab_block_parameters scicos_block_parameters;
    Format.fprintf ppf "%a = set_block_parameters (%a, params)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
  | Set_block_size (block_id, scicos_size) ->
    Format.fprintf ppf "%a = set_block_size (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_size scicos_size
  | Set_block_theta (block_id, float) ->
    Format.fprintf ppf "%a = set_block_theta (%a, %g)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      float
  | Set_diagram_3d (scsm_id, bool) ->
    Format.fprintf ppf "%a = set_diagram_3d (%a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_bool bool
  | Set_diagram_bg_color (scsm_id, scicos_color) ->
    Format.fprintf ppf "%a = set_diagram_bg_color (%a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_color scicos_color
  | Set_diagram_context (scsm_id, context) ->
    let ctx = Si "ctx" in
    Format.fprintf ppf "%a = ...@       %a;@ "
      print_scicoslab_ident ctx
      print_context context;
    Format.fprintf ppf "%a = set_diagram_context (%a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_ident ctx
  | Set_diagram_location (scsm_id, scsm_loc) ->
    Format.fprintf ppf "%a = set_diagram_location (%a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_location scsm_loc
  | Set_diagram_name (scsm_id, system_name) ->
    Format.fprintf ppf "%a = set_diagram_name (%a, %a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_value (Ss system_name)
  | Set_diagram_zoom (scsm_id, zoom_factor) ->
    Format.fprintf ppf "%a = set_diagram_zoom (%a, %g)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
      zoom_factor
  | Set_initial_time (mod_id, sv) ->
    Format.fprintf ppf "%a = set_initial_time (%a, %a)"
      print_scicoslab_model_ident mod_id
      print_scicoslab_model_ident mod_id
      print_scicoslab_value sv
  | Set_final_time (mod_id, sv) ->
    Format.fprintf ppf "%a = set_final_time (%a, %a)"
      print_scicoslab_model_ident mod_id
      print_scicoslab_model_ident mod_id
      print_scicoslab_value sv
(*
  | Set_link_properties scsm_id ->
    Format.fprintf ppf "%a = set_link_properties (%a)"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_diagram_ident scsm_id
*)
  | Set_model_name (mod_id, model_name) ->
    Format.fprintf ppf "%a = set_model_name (%a, %a)"
      print_scicoslab_model_ident mod_id
      print_scicoslab_model_ident mod_id
      print_scicoslab_value (Ss model_name)
  | Set_model_workspace (mod_id, workspace) ->
    let wks = Si "wks" in
    Format.fprintf ppf "%a = ...@       %a;@ "
      print_scicoslab_ident wks
      print_workspace workspace;
    Format.fprintf ppf "%a = set_model_workspace (%a, %a)"
      print_scicoslab_model_ident mod_id
      print_scicoslab_model_ident mod_id
      print_scicoslab_ident wks
  | Set_solver_parameters (mod_id, scicos_simulation_parameters) ->
    let tol = Si "tol" in
    Format.fprintf ppf "%a = %a;@ "
      print_scicoslab_ident tol
      print_scicos_simulation_parameters scicos_simulation_parameters;
    Format.fprintf ppf "%a = set_solver_parameters (%a, %a)"
      print_scicoslab_model_ident mod_id
      print_scicoslab_model_ident mod_id
      print_scicoslab_ident tol
  | Set_super_block_atomic_property (block_id, scicos_bool) ->
    Format.fprintf ppf "%a = set_super_block_atomic_property (%a, %a)"
      print_scicoslab_block_ident block_id
      print_scicoslab_block_ident block_id
      print_scicoslab_bool scicos_bool
  | Define_function (scsm_id, fun_id, scicoslab_idents, code) ->
    Format.fprintf ppf
      "@ function %a = %a (%a)@ @    @[<v>%a@]@ @ endfunction"
      print_scicoslab_diagram_ident scsm_id
      print_scicoslab_function_ident fun_id
      print_scicoslab_idents scicoslab_idents
      print_code code
  | Set_function_call (id, fun_id, scicoslab_idents) ->
    Format.fprintf ppf
      "@[<v>%a = %a (%a)@]"
      print_scicoslab_ident id
      print_scicoslab_function_ident fun_id
      print_scicoslab_idents scicoslab_idents
(*
  | Translate_matlab_script (id, msci) ->
      prerr_endline (Printf.sprintf "Translate_matlab_script %s" msci);
    Format.fprintf ppf
      "%a = %a"
      print_scicoslab_ident id
      print_matlab_script msci
*)
  | Comment s ->
    Format.fprintf ppf "//%s" s

and print_code ppf code =

  let rec pr_instructions ppf = function
    | [] -> ()
    | [ instruct ] -> print_instruction ppf instruct
    | instruct :: instructs ->
      Format.fprintf ppf "%a;@ %a"
        print_instruction instruct
        pr_instructions instructs in

  let rec pr_code ppf = function
    | List l -> pr_instructions ppf l
    | Concat (c1, c2) ->
      Format.fprintf ppf "%a;@ %a"
        pr_code c1
        pr_code c2 in

  Format.fprintf ppf "@[<v>%a;@]" pr_code code
;;

let print_translated_file ppf code =

  let banner =
    Printf.sprintf "\
    // Automatically generated by %s version %s"
      (Configuration.get_software_name ())
      (Configuration.get_software_version ())
  and source_file =
    Printf.sprintf "\
    // from MDL source file %s"
      (Configuration.get_source_file ()) in

  let prelude = "" in

  Format.fprintf ppf "@[<v>%s@ %s@ %s@ %a@]"
    banner source_file
    prelude
    print_code code
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
