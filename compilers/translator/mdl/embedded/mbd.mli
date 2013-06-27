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

(* $Id$ *)

val mbd_exp :
  string list * Mbd_ast.operator list ->
  Mbd_splice_ast.expression ->
  string list * Mbd_ast.operator list
;;

val mbd_exp_args :
  string list * Mbd_ast.operator list ->
  Mbd_splice_ast.pattern list ->
  string list * Mbd_ast.operator list
;;

val mbd :
  Mbd_splice_ast.expression -> string list * Mbd_ast.operator list
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
