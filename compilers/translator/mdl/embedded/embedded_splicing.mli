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
  Embedded_splice_ast.expression -> Embedded_splice_ast.expression
;;

val is_spliced : Embedded_splice_ast.expression -> bool
;;

val splice_extract :
  Embedded_splice_ast.expression ->
  Embedded_splice_ast.expressions -> Embedded_splice_ast.expression
;;
val splice_matrix :
  Embedded_splice_ast.expressions list ->
  Embedded_splice_ast.expressions list
;;
*)

val splice : Embedded_deep_ast.expression -> Embedded_splice_ast.expression
;;

val fully_un_splice :
  Embedded_splice_ast.expression -> Embedded_splice_ast.expression
;;

(*
val fully_un_splice_clauses :
  Embedded_splice_ast.clauses -> Embedded_splice_ast.clauses
*)
(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
