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

type scicoslab_block_ident =
  | Sbi of string
;;

type scicoslab_block_tag_ident =
  | Sbti of string
;;

type scicoslab_diagram_ident =
  | Sdi of string
;;

type scicoslab_model_ident =
  | Smi of string
;;

type scicoslab_ident =
  | Si of string
;;

type scicoslab_function_ident =
  | Sfi of string
;;

type scicos_block_type =
  | Sbt of string
;;

type scicoslab_value =
  | Sv of string
  | Ss of string
;;

type scicos_block_parameters =
  (scicoslab_ident * scicoslab_value) Ulist1.t
;;

type param_mask_value = {
   param_prompt : string;
   param_value : scicoslab_value;
}
;;

type mask = {
  mask_title : string;
  mask_params :
    (scicoslab_ident * Mdl_basics.natural * param_mask_value) list;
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

type connector_src = Cs of scicoslab_block_tag_ident * Mdl_ast.connector
and connector_dst = Cd of scicoslab_block_tag_ident * Mdl_ast.connector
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

type scicoslab_location = {
  sl_xmin : float;
  sl_xmax : float;
  sl_ymin : float;
  sl_ymax : float;
}
;;

type text = string;;
type scicoslab_code = string;;

type scicos_simulation_parameters = {
  ssp_abs_tol : string;
  ssp_rel_tol : string;
  ssp_tim_tol : string;
  ssp_delta_t : string;
  ssp_rt_scale : string;
  ssp_solver : string;
  ssp_max_step : string;
}
;;

type instruction =
  | Add_block of
      scicoslab_diagram_ident * scicoslab_block_tag_ident *
      scicoslab_block_ident
  | Add_event_link of
      scicoslab_diagram_ident * connector_src * connector_dst *
      scicos_point list
  | Add_explicit_link of
      scicoslab_diagram_ident * connector_src * connector_dst *
      scicos_point list
  | Define_function of
      scicoslab_diagram_ident * scicoslab_function_ident *
      scicoslab_ident list * code
  | Evaluate_model of scicoslab_model_ident * scicoslab_ident
  | Fill_super_block of scicoslab_block_ident * scicoslab_diagram_ident
  | Set_super_block_atomic_property of scicoslab_block_ident * bool
  | Instantiate_block of scicoslab_block_ident * scicos_block_type
  | Instantiate_super_block of scicoslab_block_ident
  | Instantiate_diagram of scicoslab_diagram_ident
  | Set_block_bg_color of scicoslab_block_ident * scicos_color
  | Set_block_fg_color of scicoslab_block_ident * scicos_color
  | Set_block_evtnin of scicoslab_block_ident * Mdl_basics.natural
  | Set_block_evtnout of scicoslab_block_ident * Mdl_basics.natural
  | Set_block_flip of scicoslab_block_ident * bool
  | Set_block_icon of scicoslab_block_ident * scicoslab_code
  | Set_block_icon_text of scicoslab_block_ident * text
  | Set_block_ident of scicoslab_block_ident * block_name
  | Set_block_mask of scicoslab_block_ident * mask
  | Set_block_nin of scicoslab_block_ident * Mdl_basics.natural
  | Set_block_nout of scicoslab_block_ident * Mdl_basics.natural
  | Set_block_origin of scicoslab_block_ident * scicos_point
  | Set_block_parameters of scicoslab_block_ident * scicos_block_parameters
  | Set_block_size of scicoslab_block_ident * scicos_size
  | Set_block_theta of scicoslab_block_ident * float
  | Set_diagram_3d of scicoslab_diagram_ident * bool
  | Set_diagram_bg_color of scicoslab_diagram_ident * scicos_color
  | Set_diagram_context of scicoslab_diagram_ident * context
(*  | Set_diagram_link_properties of scicoslab_diagram_ident * ... *)
  | Set_diagram_location of scicoslab_diagram_ident * scicoslab_location
  | Set_diagram_name of scicoslab_diagram_ident * diagram_name
  | Set_diagram_zoom of scicoslab_diagram_ident * float
  | Set_function_call of
      scicoslab_ident * scicoslab_function_ident * scicoslab_ident list

  | Set_model_name of scicoslab_model_ident * model_name
  | Set_model_final_simulation_time of scicoslab_model_ident * scicoslab_value
  | Set_model_initial_simulation_time of scicoslab_model_ident * scicoslab_value
  | Set_model_init_fcn of scicoslab_model_ident * scicoslab_code
  | Set_model_postload_fcn of scicoslab_model_ident * scicoslab_code
  | Set_model_postlude of scicoslab_model_ident * scicoslab_code
  | Set_model_preload_fcn of scicoslab_model_ident * scicoslab_code
  | Set_model_prelude of scicoslab_model_ident * scicoslab_code
  | Set_model_start_fcn of scicoslab_model_ident * scicoslab_code
  | Set_model_stop_fcn of scicoslab_model_ident * scicoslab_code
  | Set_model_workspace of scicoslab_model_ident * workspace

  | Set_model_solver_parameters of
      scicoslab_model_ident * scicos_simulation_parameters
  | Comment of string

and code = instruction Concat_list.clist
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
