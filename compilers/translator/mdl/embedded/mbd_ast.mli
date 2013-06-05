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

(* $Id: ast.mli,v 1.1 2011-08-08 19:09:58 weis Exp $ *)

type operator = string;;
type label = string;;

type expression =
   | E_number of string
   | E_string of string
   | E_variable of string
   | E_parameter of string
   | E_binary of operator * expression * expression
   | E_unary of operator * expression
   | E_apply of expression * expression list
   | E_record_access of expression * label
   | E_bracket of expression
   | E_paren of expression
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
