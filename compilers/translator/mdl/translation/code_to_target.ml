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

(* $Id: code_to_scicoslab.mli 5339 2013-05-03 13:31:06Z weis $ *)

(** The procedure to print the translator instructions to a target language
  source file that generates the Scicos translation of an MDL file. *)

let print_translated_file ppf code =
  match Configuration.get_target_language () with
  | Mdl_configuration.ScicosLab ->
    Code_to_scicoslab.print_translated_file ppf code
  | Mdl_configuration.Nsp ->
    Code_to_nsp.print_translated_file ppf code
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
