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

val genr :
  Instructions.scicoslab_block_ident ->
  Genr_block.genr_info -> Instructions.code
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
