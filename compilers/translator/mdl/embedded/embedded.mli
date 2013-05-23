(***********************************************************************)
(*                                                                     *)
(*                        Caml examples                                *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                        INRIA Rocquencourt                           *)
(*                                                                     *)
(*  Copyright (c) 1994-2011, INRIA                                     *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  Distributed under the BSD license.                                 *)
(*                                                                     *)
(***********************************************************************)

(* $Id: polish.ml,v 1.2 2011-08-11 15:50:40 weis Exp $ *)

val polish_exp :
  string list * Embedded_ast.operator list ->
  Embedded_splice_ast.expression ->
  string list * Embedded_ast.operator list
;;

val polish_exp_args :
  string list * Embedded_ast.operator list ->
  Embedded_splice_ast.pattern list ->
  string list * Embedded_ast.operator list
;;

val polish :
  Embedded_splice_ast.expression -> string list * Embedded_ast.operator list
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
