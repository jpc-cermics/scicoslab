(***********************************************************************)
(*                                                                     *)
(*                           Objective Caml                            *)
(*                                                                     *)
(*            Xavier Leroy, projet Cristal, INRIA Rocquencourt         *)
(*                                                                     *)
(*  Copyright 1997 Institut National de Recherche en Informatique et   *)
(*  Automatique.  Distributed only by permission.                      *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

(* Auxiliary type for reporting syntax errors *)

type error =
  | Unclosed of Mtlb_location.t * string * Mtlb_location.t * string
  | Other of Mtlb_location.t
;;

exception Error of error;;
exception Escape_error;;

val report_error: error -> unit;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
