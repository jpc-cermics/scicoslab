(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: code_to_scicoslab.mli 5339 2013-05-03 13:31:06Z weis $ *)

(** The procedures to translate MatLab code to Scicoslab code. *)

open Mdl_configuration;;

let print _ppf =
  match Configuration.get_target_language () with
  | Mdl_configuration.ScicosLab ->
    M_transl_to_scicoslab.translate_file Myformat.std_formatter
  | Mdl_configuration.Nsp ->
    M_transl_to_nsp.translate_file Myformat.std_formatter;;
(** Reads a MatLab file, translates it to the target language, and prints
    the translation onto the formatter argument. *)

let translate s =
  match Configuration.get_target_language () with
  | ScicosLab -> M_transl_to_scicoslab.translate_string s
  | Nsp -> M_transl_to_nsp.translate_string s
;;
(** Reads a string that contains a MatLab expression and
    returns its translation to the target_language as a string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
