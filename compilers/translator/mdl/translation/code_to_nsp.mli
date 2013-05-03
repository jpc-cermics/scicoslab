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

(* $Id: code_to_scicoslab.mli 5315 2013-04-30 21:11:12Z weis $ *)

(** The procedure to print the NSP instructions to generate
  the Scicos translation of an MDL file. *)

val print_translated_file : Format.formatter -> Instructions.code -> unit
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
