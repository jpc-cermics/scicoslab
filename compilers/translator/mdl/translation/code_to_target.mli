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

val print_translated_file : Format.formatter -> Instructions.code -> unit
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
