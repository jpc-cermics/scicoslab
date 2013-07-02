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

open Mbd_deep_ast;;
(* For unop and binop and label *)

type expressions = expression list
and expression =
   | S_colon
   | S_dollar
   | S_number of string
   | S_string of string
   | S_variable of string
   | S_parameter of int
   | S_unary of unop * expression
   | S_binary of binop * expression * expression
   | S_apply of expression * expressions
   | S_record_access of expression * Mbd_ast.label
   | S_paren of expression
   | S_bracket of expression
   | S_splice of expression
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
