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
  | Mdl_configuration.Target_mtlb _ ->
    Say.fatal_error
      "No point in translating Simulink code to matlab/octave code."

  | Mdl_configuration.Target_simulink lang ->
    (match lang with
    | Mdl_configuration.ScicosLab ->
      Code_to_scicoslab.print_translated_file ppf code
    | Mdl_configuration.Nsp ->
      Code_to_nsp.print_translated_file ppf code

    | Mdl_configuration.Hypermath ->
      Code_to_hypermath.print_translated_file ppf code)

  | Mdl_configuration.Target_sime _ ->
    Say.fatal_error
      "No point in translating Simulink code to embedded expression."
;;
(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
