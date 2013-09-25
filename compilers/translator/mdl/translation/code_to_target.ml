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

(** The procedure to print the translator instructions to a target language
  source file that generates the Scicos translation of an MDL file. *)

let print_translated_file ppf code =
  match Configuration.get_target_language () with
  | Mdl_configuration.ScicosLab ->
    Code_to_scicoslab.print_translated_file ppf code
  | Mdl_configuration.Nsp ->
    Code_to_nsp.print_translated_file ppf code
  | Mdl_configuration.Hypermath ->
    Code_to_hypermath.print_translated_file ppf code
  | Mdl_configuration.Octave ->
    Say.fatal_error "No way to translate Simulink code to Octave."
  | Mdl_configuration.Mtlb ->
    Say.fatal_error "No point in translating Simulink to Mtlb."
  | Mdl_configuration.Matlab ->
    Say.fatal_error "No point in translating Simulink to Matlab."
  | Mdl_configuration.E_scicos ->
    Say.fatal_error
      "No point in translating Simulink code to Scicos expression."
  | Mdl_configuration.E_simulink ->
    Say.fatal_error
      "No point in translating Simulink code to Simulink expression."
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
