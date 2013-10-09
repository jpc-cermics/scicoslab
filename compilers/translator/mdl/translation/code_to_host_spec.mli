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

(* $Id: nsp_specific_transl.ml 6126 2013-10-08 15:49:56Z cfranchi $ *)

(** The specific format strings and formatters for any host translation. *)

module type HOST_SPECIFIC_TRANSL = sig

  type host_code = string;;

  val target_string : string -> string;;

  val print_binding_format :
    (string ->
     (Format.formatter -> Instructions.matlab_value -> unit) ->
     Instructions.matlab_value -> unit, Format.formatter, unit)
    format
  ;;

  val print_mask_binding :
    (Format.formatter -> Instructions.matlab_value -> unit) ->
    Format.formatter ->
    Instructions.host_ident * Instructions.param_mask_value -> unit
  ;;

  val evaluate_model_format :
    ((Format.formatter -> Instructions.host_model_ident -> unit) ->
     Instructions.host_model_ident ->
     (Format.formatter -> Instructions.host_model_ident -> unit) ->
     Instructions.host_model_ident -> unit, Format.formatter, unit)
    format
  ;;

  val set_block_mask_format :
    ((Format.formatter ->
      (Instructions.host_ident * Instructions.param_mask_value) list -> unit) ->
     (Instructions.host_ident * Instructions.param_mask_value) list -> unit,
       Format.formatter, unit)
    format
  ;;

  val set_block_parameters_format :
    ((Format.formatter -> Instructions.scicos_block_parameters -> unit) ->
     Instructions.scicos_block_parameters -> unit, Format.formatter, unit)
    format
  ;;

  val set_diagram_context_format :
    ((Format.formatter -> Instructions.host_ident -> unit) ->
     Instructions.host_ident ->
     (Format.formatter -> Instructions.context -> unit) ->
     Instructions.context -> unit, Format.formatter, unit)
    format
  ;;

  val host_prelude : host_code;;

end
;;

module Make (Host_specific_transl : HOST_SPECIFIC_TRANSL) : sig
    val print_translated_file : Format.formatter -> Instructions.code -> unit;;
  end
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
