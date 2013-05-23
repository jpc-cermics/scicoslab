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

(* $Id: splice_ast.mli,v 1.1 2011-08-08 19:09:58 weis Exp $ *)

(*
val un_splice :
  Mbd_splice_ast.expression -> Mbd_splice_ast.expression
;;

val is_spliced : Mbd_splice_ast.expression -> bool
;;

val splice_extract :
  Mbd_splice_ast.expression ->
  Mbd_splice_ast.expressions -> Mbd_splice_ast.expression
;;
val splice_matrix :
  Mbd_splice_ast.expressions list ->
  Mbd_splice_ast.expressions list
;;
*)

val splice : Mbd_deep_ast.expression -> Mbd_splice_ast.expression
;;

val fully_un_splice :
  Mbd_splice_ast.expression -> Mbd_splice_ast.expression
;;

(*
val fully_un_splice_clauses :
  Mbd_splice_ast.clauses -> Mbd_splice_ast.clauses
*)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
