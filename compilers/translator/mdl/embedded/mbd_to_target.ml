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

(* $Id: m_to_target.ml 5656 2013-07-02 11:30:09Z weis $ *)

(** The procedures to translate Simulink embedded expressions to Scicos expressions. *)

open Mdl_configuration;;

let translate_file _ppf _fname =
  ()
;;

let translate_string s = s
;;

let print ppf =
  match Configuration.get_target_language () with
  | Mdl_configuration.ScicosLab
  | Mdl_configuration.Nsp
  | Mdl_configuration.Octave
  | Mdl_configuration.Matlab
  | Mdl_configuration.Hypermath
  | Mdl_configuration.Simulink ->
    Say.fatal_error "Simulink embedded expressions can only be translated to to scicos expressions"
  | Mdl_configuration.Scicos ->
    translate_file ppf
;;
(** Reads a Simulink embedded expression file, translates it to the target language, and prints
    the translation onto the formatter argument. *)

let translate s =
  match Configuration.get_target_language () with
  | ScicosLab
  | Nsp
  | Octave | Matlab
  | Hypermath ->
    Say.fatal_error "Simulink embedded expressions can only be translated to to scicos expressions"
  | Mdl_configuration.Simulink -> s
  | Mdl_configuration.Scicos -> translate_string s
;;
(** Reads a string that contains a Simulink embedded expression and
    returns its translation to the target_language as a string. *)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
