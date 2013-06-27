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

val pprint: Format.formatter -> Mbd_splice_ast.expression -> unit;;
val pstring_of_spliced_expression: Mbd_splice_ast.expression -> string;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
