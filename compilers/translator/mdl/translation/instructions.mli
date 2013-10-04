(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2011 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

(** The set of instructions to generate Scicos schemes. *)

open Mdl_ast;;
open Mdl_deep_ast;;

type diagram_name = string
;;

type scicos_color =
  | Sc of rgb_color
;;

type scicos_block_type =
  | Sbt of string
;;

type matlab_value =
  | Sv of string
  | Ss of string
;;

type host_block_ident =
  | Sbi of string
;;

type host_block_tag_ident =
  | Sbti of string
;;

type host_diagram_ident =
  | Sdi of string
;;

type host_model_ident =
  | Smi of string
;;

type host_ident =
  | Si of string
;;

type host_function_ident =
  | Sfi of string
;;

type scicos_block_parameters =
  (host_ident * matlab_value) Ulist1.t
;;

type param_mask_value = {
   param_prompt : string;
   param_value : matlab_value;
}
;;

type mask = {
  mask_title : string;
  mask_params :
    (host_ident * Mdl_basics.natural * param_mask_value) list;
}
;;

type matlab_script = string
;;

type context =
   | Context_code of matlab_script
   | Context_bindings of scicos_block_parameters
   | Context_info of scicos_block_parameters
;;

type workspace = Mdl_implementation_explicit_ast.explicit_model_workspace
;;

type connector_src = Cs of host_block_tag_ident * Mdl_ast.connector
and connector_dst = Cd of host_block_tag_ident * Mdl_ast.connector
;;

type scicos_point = {
  sp_x : float;
  sp_y : float;
}
;;

type scicos_size = {
  ss_w : float;
  ss_h : float;
}
;;

type scicos_location = {
  sl_xmin : float;
  sl_xmax : float;
  sl_ymin : float;
  sl_ymax : float;
}
;;

type text = string;;
type matlab_code = string;;

type scicos_simulation_parameters = {
  ssp_abs_tol : matlab_code;
  ssp_rel_tol : matlab_code;
  ssp_tim_tol : matlab_code;
  ssp_delta_t : matlab_code;
  ssp_rt_scale : matlab_code;
  ssp_solver : matlab_code;
  ssp_max_step : matlab_code;
}
;;

type code = instruction Concat_list.clist

and instruction =
  | Add_block of
      host_diagram_ident * host_block_tag_ident * host_block_ident
  | Add_event_link of
      host_diagram_ident * connector_src * connector_dst * scicos_point list
  | Add_explicit_link of
      host_diagram_ident * connector_src * connector_dst * scicos_point list
  | Define_function of
      host_diagram_ident * host_function_ident *
      host_ident list * code
  | Evaluate_model of host_model_ident * host_ident
  | Fill_super_block of host_block_ident * host_diagram_ident
  | Set_super_block_atomic_property of host_block_ident * bool
  | Instantiate_block of host_block_ident * scicos_block_type
  | Instantiate_super_block of host_block_ident
  | Instantiate_diagram of host_diagram_ident
  | Set_block_bg_color of host_block_ident * scicos_color
  | Set_block_fg_color of host_block_ident * scicos_color
  | Set_block_evtnin of host_block_ident * Mdl_basics.natural
  | Set_block_evtnout of host_block_ident * Mdl_basics.natural
  | Set_block_flip of host_block_ident * bool
  | Set_block_icon of host_block_ident * matlab_code
  | Set_block_icon_text of host_block_ident * text
  | Set_block_ident of host_block_ident * block_name
  | Set_block_mask of host_block_ident * mask
  | Set_block_nin of host_block_ident * Mdl_basics.natural
  | Set_block_nout of host_block_ident * Mdl_basics.natural
  | Set_block_origin of host_block_ident * scicos_point
  | Set_block_parameters of host_block_ident * scicos_block_parameters
  | Set_block_size of host_block_ident * scicos_size
  | Set_block_theta of host_block_ident * float
  | Set_diagram_3d of host_diagram_ident * bool
  | Set_diagram_bg_color of host_diagram_ident * scicos_color
  | Set_diagram_context of host_diagram_ident * context
(*  | Set_diagram_link_properties of host_diagram_ident * ... *)
  | Set_diagram_location of host_diagram_ident * scicos_location
  | Set_diagram_name of host_diagram_ident * diagram_name
  | Set_diagram_zoom of host_diagram_ident * float
  | Set_function_call of
      host_ident * host_function_ident * host_ident list

  | Set_model_name of host_model_ident * model_name

  | Set_model_close_fcn of host_model_ident * matlab_code
  | Set_model_final_simulation_time of host_model_ident * matlab_value
  | Set_model_init_fcn of host_model_ident * matlab_code
  | Set_model_initial_simulation_time of host_model_ident * matlab_value
  | Set_model_postload_fcn of host_model_ident * matlab_code
  | Set_model_postlude of host_model_ident * matlab_code
  | Set_model_postsave_fcn of host_model_ident * matlab_code
  | Set_model_preload_fcn of host_model_ident * matlab_code
  | Set_model_prelude of host_model_ident * matlab_code
  | Set_model_presave_fcn of host_model_ident * matlab_code
  | Set_model_start_fcn of host_model_ident * matlab_code
  | Set_model_stop_fcn of host_model_ident * matlab_code
  | Set_model_workspace of host_model_ident * workspace

  | Set_model_solver_parameters of
      host_model_ident * scicos_simulation_parameters
  | Comment of string

;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
