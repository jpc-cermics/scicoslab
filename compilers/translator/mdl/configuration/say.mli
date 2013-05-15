(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

val warning : string -> unit
;;

val fatal_error : string -> 'a
;;

val debug : string -> unit
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
