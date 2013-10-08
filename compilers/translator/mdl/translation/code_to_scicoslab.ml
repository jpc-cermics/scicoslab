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

(** The set of instructions to generate Scicos schemes for Scicoslab. *)

module Code_to_this_host = Code_to_host.Make (Scicoslab_specific_transl);;

let print_translated_file = Code_to_this_host.print_translated_file;;

(*
open Mdl_ast;;
open Mdl_deep_ast;;
open Instructions;;
open Concat_list;;

let target_string s =

  let lim = String.length s - 1 in
  let accu = Buffer.create (lim + 2) in

  let rec loop i =
    if i <= lim then
      begin
        (match s.[i] with
         | '\"' -> Buffer.add_string accu "\"\""
         | '\'' -> Buffer.add_string accu "\'\'"
         | '\n' -> Buffer.add_string accu "\\n"
         | c -> Buffer.add_char accu c
        );
        loop (i + 1);
      end in

  Buffer.add_char accu '\"';
  loop 0;
  Buffer.add_char accu '\"';
  Buffer.contents accu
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

let matlab_string_of_mdl_string s =
  let lim = String.length s - 1 in
  let accu = Buffer.create (lim + 2) in

  let rec loop i =
    if i <= lim then
      begin
        (match s.[i] with
         | '\'' -> Buffer.add_string accu "''"
         | c -> Buffer.add_char accu c
        );
        loop (i + 1);
      end in

  Buffer.add_char accu '\'';
  loop 0;
  Buffer.add_char accu '\'';
  Buffer.contents accu
;;

let translate_matlab_script script =
  let target_script =
    Say.debug
      (Printf.sprintf "translate_matlab_script script <- \"%s\"" script);
    try M_to_target.translate_script script with
    | x ->
      Say.debug (Printf.sprintf
        "translate_matlab_script failed for script: \"%s\""
        script);
      raise x in
  Say.debug (Printf.sprintf
    "translate_matlab_script script -> \"%s\""
    target_script);
  target_script
;;

let translate_matlab_expression expression =
  let target_expression =
    Say.debug
      (Printf.sprintf "translate_matlab_expression expression <- \"%s\"" expression);
    try M_to_target.translate_expression expression with
    | x ->
      Say.debug (Printf.sprintf
        "translate_matlab_expression failed for expression: \"%s\""
        expression);
      raise x in
  Say.debug (Printf.sprintf
    "translate_matlab_expression expression -> \"%s\""
    target_expression);
  target_expression
;;

let translate_target_value = function
  | Sv v -> translate_matlab_expression v
  | Ss s -> s
;;

let print_target_value ppf v =
  Format.fprintf ppf "%s" (target_string (translate_target_value v))
;;

let print_target_script ppf script =

(*prerr_endline ("print_target_script |" ^ script ^ "|");*)

  let lim = String.length script - 1 in
  let accu = Buffer.create (lim + 2) in

  let print_buffer b first =
    let s = Buffer.contents b in
(*prerr_endline ("printing buffer line " ^ s);*)
    Buffer.clear b;
    Format.fprintf ppf
      (* with ocaml 3.12 we can not factorize format_of_string *)
      (if first then
          format_of_string "\"%s\"" else
          format_of_string ";@ \"%s\"")
      s in

  let rec loop i first =
    if i <= lim then
      match script.[i] with
      | '\"' -> Buffer.add_string accu "\"\""; loop (succ i) first
      | '\'' -> Buffer.add_string accu "\'\'"; loop (succ i) first
      | '\n' -> print_buffer accu first; loop (succ i) false
      | c -> Buffer.add_char accu c; loop (succ i) first
    else
    if Buffer.length accu > 0 then print_buffer accu first in

  loop 0 true
;;

let print_matlab_script ppf script =
  print_target_script ppf (translate_matlab_script script)
;;

let print_context ppf =

  let print_binding comment ppf (Si id, v) =
    match comment with
    | Not_commented ->
      Format.fprintf ppf "%s = %a" id print_target_value v
    | Commented ->
      let v =
        match v with
        | Sv v -> Ss v
        | Ss _ -> v in
      Format.fprintf ppf "%s"
        (target_string
           (Printf.sprintf "// %s = %s"
              id (target_string (translate_target_value v)))) in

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
    Format.fprintf ppf "[@[<v>%a@]]"
      (pr_bindings comment)
      (binding :: bindings) in

  function
  | Context_code script -> print_matlab_script ppf script
  | Context_bindings bindings -> print_bindings Not_commented ppf bindings
  | Context_info bindings -> print_bindings Commented ppf bindings
;;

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
          Printf.sprintf "load (%s)" (matlab_string_of_mdl_string fname)
        end
      | Deep_code_workspace {
          workspace_data_source = Some _fname;
          workspace_code_source = code;
        } ->
        begin match code with
        | Code_source_string code -> code
        | Code_source_file fname ->
          Printf.sprintf "load (%s)" (matlab_string_of_mdl_string fname)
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

  Format.fprintf ppf "[@[<v>%a@]]" pr_workspace_items workspace
;;

let print_matlab_script_as_value ppf matlab_code =
  Format.fprintf ppf "[@[<v>%a@]]" print_matlab_script matlab_code
;;

let print_target_bool ppf b =
  Format.fprintf ppf "%d" (if b then 1 else 0)
;;

let print_target_block_ident ppf = function
  | Sbi s -> Format.fprintf ppf "%s" s
;;

let print_target_block_tag_ident ppf = function
  | Sbti s -> Format.fprintf ppf "%s" s
;;

let print_target_diagram_ident ppf = function
  | Sdi s -> Format.fprintf ppf "%s" s
;;

let print_target_model_ident ppf = function
  | Smi s -> Format.fprintf ppf "%s" s
;;

let print_target_function_ident ppf = function
  | Sfi s -> Format.fprintf ppf "%s" s
;;

let print_target_ident ppf = function
  | Si s -> Format.fprintf ppf "%s" s
;;

let print_target_idents ppf target_idents =

  let rec loop ppf = function
  | [] -> ()
  | [ id ] -> Format.fprintf ppf "%a" print_target_ident id
  | id :: idents ->
    Format.fprintf ppf "%a,@ %a"
      print_target_ident id
      loop idents in

  Format.fprintf ppf "@[%a@]" loop target_idents
;;

let print_target_point ppf { sp_x = x; sp_y = y; } =
  Format.fprintf ppf "[%g, %g]" x y
;;

let print_target_size ppf { ss_w = w; ss_h = h; } =
  Format.fprintf ppf "[%g, %g]" w h
;;

let print_block_type ppf = function
  | Sbt s -> Format.fprintf ppf "%a" print_target_value (Ss s)
;;

let print_target_color ppf = function
  | Sc { red = r; green = g; blue = b; } ->
    Format.fprintf ppf "[%g, %g, %g]" r g b
;;

let print_target_port_value ppf = function
  | Port_trigger ->
    Format.fprintf ppf "%a" print_target_value (Ss "trigger")
  | Port_enable ->
    Format.fprintf ppf "%a" print_target_value (Ss "enable")
  | Port_state ->
    Format.fprintf ppf "%a" print_target_value (Ss "state")
  | Port_number natural ->
    Format.fprintf ppf "%a" print_target_value (Ss (string_of_int natural))
  | Port_ident ident ->
    Format.fprintf ppf "%a" print_target_value (Ss ident)
;;

let print_target_connector ppf (block_tag, port_value) =
  Format.fprintf ppf "[%a, %a]"
    print_target_block_tag_ident block_tag
    print_target_port_value port_value
;;

let print_target_connector_src ppf = function
  | Cs (block_tag, c) ->
    Format.fprintf ppf "%a"
      print_target_connector (block_tag, c.connector_port)
;;

let print_target_connector_dst ppf = function
  | Cd (block_tag, c) ->
    Format.fprintf ppf "%a"
      print_target_connector (block_tag, c.connector_port)
;;

let print_target_location ppf {
    sl_xmin = xmin; sl_ymin = ymin;
    sl_xmax = xmax; sl_ymax = ymax;
  } =
  Format.fprintf ppf "[%g, %g, %g, %g]" xmin ymin xmax ymax
;;

let print_target_block_parameters ppf scicos_block_parameters =
  let print_binding ppf (Si id, v) =
    Format.fprintf ppf "params.%s = %a"
      id print_target_value v in

  let rec pr_bindings ppf = function
    | [] -> ()
    | [ binding ] -> Format.fprintf ppf "%a" print_binding binding
    | binding :: bindings ->
      Format.fprintf ppf "%a;@ %a"
        print_binding binding pr_bindings bindings in

  let binding, bindings = scicos_block_parameters in
  Format.fprintf ppf "%a;" pr_bindings (binding :: bindings)
;;

let print_target_mask_parameters ppf mask_params =
  let print_binding ppf
      (Si id, { param_prompt = prompt; param_value = v; }) =
    Format.fprintf ppf "params.%s.value = %a;@ "
      id print_target_value v;
    Format.fprintf ppf "params.%s.prompt = %a"
      id print_target_value (Ss prompt) in

  let rec pr_bindings ppf = function
    | [] -> ()
    | [ binding ] -> Format.fprintf ppf "%a" print_binding binding
    | binding :: bindings ->
      Format.fprintf ppf "%a;@ %a"
        print_binding binding pr_bindings bindings in

  pr_bindings ppf mask_params
;;

let print_target_points ppf points =
  let print_point ppf { sp_x = x; sp_y = y; } =
    Format.fprintf ppf "%g, %g" x y in

  let rec pr_points ppf = function
    | [] -> ()
    | [ point ] -> Format.fprintf ppf "%a" print_point point
    | point :: points ->
      Format.fprintf ppf "%a; %a" print_point point pr_points points in

  Format.fprintf ppf "[%a]" pr_points points
;;

let print_model_script_binding mod_id bound_id host_binding_function ppf matlab_code =
  let bi = Si bound_id in
  Format.fprintf ppf
    "@[<v 3>\
       %a = ...@ \
          %a@];@ "
    print_target_ident bi
    print_matlab_script_as_value matlab_code;
  Format.fprintf ppf "%a = %s (%a, %a)"
    print_target_model_ident mod_id
    host_binding_function
    print_target_model_ident mod_id
    print_target_ident bi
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
    print_target_value (Sv abs_tol)
    print_target_value (Sv rel_tol)
    print_target_value (Sv tim_tol)
    print_target_value (Sv delta_t)
    print_target_value (Sv rt_scale)
    print_target_value (Sv solver)
    print_target_value (Sv max_step)
;;

let rec print_instruction ppf = function
  | Add_block (scsm_id, block_tag, block_id) ->
    Format.fprintf ppf "[%a, %a] = add_block (%a, %a)"
      print_target_diagram_ident scsm_id
      print_target_block_tag_ident block_tag
      print_target_diagram_ident scsm_id
      print_target_block_ident block_id;
  | Add_event_link (scsm_id, connector_src, connector_dst, points) ->
    Format.fprintf ppf "%a = add_event_link (%a, %a, %a, %a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      print_target_connector_src connector_src
      print_target_connector_dst connector_dst
      print_target_points points
  | Add_explicit_link (scsm_id, connector_src, connector_dst, points) ->
    Format.fprintf ppf "%a = add_explicit_link (%a, %a, %a, %a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      print_target_connector_src connector_src
      print_target_connector_dst connector_dst
      print_target_points points
(*
  | Define_context (sci, context) ->
    Format.fprintf ppf "%a = ...@       %a"
      print_target_ident sci
      print_context context
  | Define_workspace (sci, workspace) ->
    Format.fprintf ppf "%a = ...@       %a"
      print_target_ident sci
      print_workspace workspace
*)
  | Evaluate_model (mod_id, sci) ->
    Format.fprintf ppf "@ %a = evaluate_model (%a, %%scicos_context);@ "
      print_target_model_ident mod_id
      print_target_model_ident mod_id;
    Format.fprintf ppf "@ %a = %a"
      print_target_ident sci
      print_target_model_ident mod_id
  | Fill_super_block (block_id, scsm_id) ->
    Format.fprintf ppf "%a = fill_super_block (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_diagram_ident scsm_id
  | Instantiate_block (block_id, block_type) ->
    Format.fprintf ppf "%a = instantiate_block (%a)"
      print_target_block_ident block_id
      print_block_type block_type
  | Instantiate_super_block block_id ->
    Format.fprintf ppf "%a = instantiate_super_block ()"
      print_target_block_ident block_id
  | Instantiate_diagram scsm_id ->
    Format.fprintf ppf
      "%a = instantiate_diagram ()"
      print_target_diagram_ident scsm_id
  | Set_block_bg_color (block_id, scicos_color) ->
    Format.fprintf ppf "%a = set_block_bg_color (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_color scicos_color
  | Set_block_fg_color (block_id, scicos_color) ->
    Format.fprintf ppf "%a = set_block_fg_color (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_color scicos_color
  | Set_block_evtnin (block_id, natural) ->
    Format.fprintf ppf
      "%a = set_block_evtnin (%a, %d)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      natural
  | Set_block_evtnout (block_id, natural) ->
    Format.fprintf ppf
      "%a = set_block_evtnout (%a, %d)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      natural
  | Set_block_flip (block_id, bool) ->
    Format.fprintf ppf "%a = set_block_flip (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_bool bool
  | Set_block_icon (block_id, matlab_code) ->
    Format.fprintf ppf "%a = set_block_icon (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_value (Ss (translate_matlab_script matlab_code))
  | Set_block_icon_text (block_id, text) ->
    Format.fprintf ppf "%a = set_block_icon_text (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_value (Ss text)
  | Set_block_ident (block_id, block_name) ->
    Format.fprintf ppf "%a = set_block_ident (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_value (Ss block_name)
  | Set_block_mask (block_id, mask) ->
    Format.fprintf ppf "params = struct ();@     @[<v>%a@]@ "
      print_target_mask_parameters mask.mask_params;
    Format.fprintf ppf "%a = set_block_mask (%a, params, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_value (Ss mask.mask_title)
  | Set_block_nin (block_id, natural) ->
    Format.fprintf ppf "%a = set_block_nin (%a, %d)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      natural
  | Set_block_nout (block_id, natural) ->
    Format.fprintf ppf "%a = set_block_nout (%a, %d)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      natural
  | Set_block_origin (block_id, scicos_point) ->
    Format.fprintf ppf "%a = set_block_origin (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_point scicos_point
  | Set_block_parameters (block_id, scicos_block_parameters) ->
    Format.fprintf ppf "params = struct ();@     @[<v>%a@]@ "
      print_target_block_parameters scicos_block_parameters;
    Format.fprintf ppf "%a = set_block_parameters (%a, params)"
      print_target_block_ident block_id
      print_target_block_ident block_id
  | Set_block_size (block_id, scicos_size) ->
    Format.fprintf ppf "%a = set_block_size (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_size scicos_size
  | Set_block_theta (block_id, float) ->
    Format.fprintf ppf "%a = set_block_theta (%a, %g)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      float
  | Set_diagram_3d (scsm_id, bool) ->
    Format.fprintf ppf "%a = set_diagram_3d (%a, %a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      print_target_bool bool
  | Set_diagram_bg_color (scsm_id, scicos_color) ->
    Format.fprintf ppf "%a = set_diagram_bg_color (%a, %a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      print_target_color scicos_color
  | Set_diagram_context (scsm_id, context) ->
    let ctx = Si "ctx" in
    Format.fprintf ppf "%a = ...@       %a;@ "
      print_target_ident ctx
      print_context context;
    Format.fprintf ppf "%a = set_diagram_context (%a, %a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      print_target_ident ctx
  | Set_diagram_location (scsm_id, scsm_loc) ->
    Format.fprintf ppf "%a = set_diagram_location (%a, %a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      print_target_location scsm_loc
  | Set_diagram_name (scsm_id, system_name) ->
    Format.fprintf ppf "%a = set_diagram_name (%a, %a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      print_target_value (Ss system_name)
  | Set_diagram_zoom (scsm_id, zoom_factor) ->
    Format.fprintf ppf "%a = set_diagram_zoom (%a, %g)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
      zoom_factor
  | Set_model_initial_simulation_time (mod_id, sv) ->
    Format.fprintf ppf "%a = set_model_initial_simulation_time (%a, %a)"
      print_target_model_ident mod_id
      print_target_model_ident mod_id
      print_target_value sv
  | Set_model_final_simulation_time (mod_id, sv) ->
    Format.fprintf ppf "%a = set_model_final_simulation_time (%a, %a)"
      print_target_model_ident mod_id
      print_target_model_ident mod_id
      print_target_value sv
(*
  | Set_link_properties scsm_id ->
    Format.fprintf ppf "%a = set_link_properties (%a)"
      print_target_diagram_ident scsm_id
      print_target_diagram_ident scsm_id
*)

  | Set_model_name (mod_id, model_name) ->
    Format.fprintf ppf "%a = set_model_name (%a, %a)"
      print_target_model_ident mod_id
      print_target_model_ident mod_id
      print_target_value (Ss model_name)
  | Set_model_init_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "init_fcn" "set_model_init_fcn" ppf matlab_code
  | Set_model_close_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "close_fcn" "set_model_close_fcn" ppf matlab_code
  | Set_model_postload_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "postload_fcn" "set_model_postload_fcn" ppf matlab_code
  | Set_model_preload_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "preload_fcn" "set_model_preload_fcn" ppf matlab_code
  | Set_model_postsave_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "postsave_fcn" "set_model_postsave_fcn" ppf matlab_code
  | Set_model_presave_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "presave_fcn" "set_model_presave_fcn" ppf matlab_code
  | Set_model_postlude (mod_id, matlab_code) ->
    print_model_script_binding mod_id "postlude" "set_model_postlude" ppf matlab_code
  | Set_model_prelude (mod_id, matlab_code) ->
    print_model_script_binding mod_id "prelude" "set_model_prelude" ppf matlab_code
  | Set_model_start_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "start_fcn" "set_model_start_fcn" ppf matlab_code
  | Set_model_stop_fcn (mod_id, matlab_code) ->
    print_model_script_binding mod_id "stop_fcn" "set_model_stop_fcn" ppf matlab_code
  | Set_model_workspace (mod_id, workspace) ->
    let wks = Si "wks" in
    Format.fprintf ppf
      "@[<v 3>\
         %a = ...@ \
            %a@];@ "
      print_target_ident wks
      print_workspace workspace;
    Format.fprintf ppf "%a = set_model_workspace (%a, %a)"
      print_target_model_ident mod_id
      print_target_model_ident mod_id
      print_target_ident wks
  | Set_model_solver_parameters (mod_id, scicos_simulation_parameters) ->
    let tol = Si "tol" in
    Format.fprintf ppf "%a = %a;@ "
      print_target_ident tol
      print_scicos_simulation_parameters scicos_simulation_parameters;
    Format.fprintf ppf "%a = set_model_solver_parameters (%a, %a)"
      print_target_model_ident mod_id
      print_target_model_ident mod_id
      print_target_ident tol
  | Set_super_block_atomic_property (block_id, scicos_bool) ->
    Format.fprintf ppf "%a = set_super_block_atomic_property (%a, %a)"
      print_target_block_ident block_id
      print_target_block_ident block_id
      print_target_bool scicos_bool
  | Define_function (scsm_id, fun_id, target_idents, code) ->
    Format.fprintf ppf
      "@ function %a = %a (%a)@ @    @[<v>%a@]@ @ endfunction"
      print_target_diagram_ident scsm_id
      print_target_function_ident fun_id
      print_target_idents target_idents
      print_code code
  | Set_function_call (id, fun_id, target_idents) ->
    Format.fprintf ppf
      "@[<v>%a = %a (%a)@]"
      print_target_ident id
      print_target_function_ident fun_id
      print_target_idents target_idents
(*
  | Translate_matlab_script (id, msci) ->
      prerr_endline (Printf.sprintf "Translate_matlab_script %s" msci);
    Format.fprintf ppf
      "%a = %a"
      print_target_ident id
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

  let host_prelude = "" in

  Format.fprintf ppf "@[<v>%s@ %s@ %s@ %a@]"
    banner source_file
    host_prelude
    print_code code
;;
*)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
