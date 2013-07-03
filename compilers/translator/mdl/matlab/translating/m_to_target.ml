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

(* $Id$ *)

(** The procedures to translate MatLab code to Scicoslab code. *)

open Mdl_configuration;;

let print _ppf =
  match Configuration.get_target_language () with
  | Mdl_configuration.ScicosLab ->
    M_transl_to_scicoslab.translate_file Myformat.std_formatter
  | Mdl_configuration.Nsp ->
    M_transl_to_nsp.translate_file Myformat.std_formatter
  | Mdl_configuration.Octave
  | Mdl_configuration.Matlab ->
    M_transl_to_matlab.translate_file Myformat.std_formatter
  | Mdl_configuration.Hypermath ->
    M_transl_to_hypermath.translate_file Myformat.std_formatter
  | Mdl_configuration.Scicos | Mdl_configuration.Simulink ->
    Say.fatal_error "Cannot translate a matlab file to scicos or simulink expressions"
;;
(** Reads a MatLab file, translates it to the target language, and prints
    the translation onto the formatter argument. *)

let translate s =
  match Configuration.get_target_language () with
  | ScicosLab -> M_transl_to_scicoslab.translate_string s
  | Nsp -> M_transl_to_nsp.translate_string s
  | Octave | Matlab -> M_transl_to_matlab.translate_string s
  | Hypermath -> M_transl_to_hypermath.translate_string s
  | Mdl_configuration.Scicos | Mdl_configuration.Simulink ->
    Say.fatal_error "Cannot translate a matlab string to scicos or simulink expressions"
;;
(** Reads a string that contains a MatLab expression and
    returns its translation to the target_language as a string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
