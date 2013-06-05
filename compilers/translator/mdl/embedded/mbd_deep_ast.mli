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

(* $Id: deep_ast.mli,v 1.1 2011-08-08 19:09:58 weis Exp $ *)

type unop =
   | Uabs
   | Uand
   | Uacos | Uacosh
   | Uasin | Uasinh
   | Uatan | Uatanh
   | Uceil
   | Ucos | Ucosh
   | Uexp
   | Ufloor
   | Uint
   | Uinv
   | Ulog | Ulog10 | Ulogm
   | Uor
   | Umin | Umax
   | Uminus
   | Unot
   | Uround
   | Usign
   | Usin | Usinh
   | Usqrt
   | Utan | Utanh
;;

type binop =
   | Badd | Bsub | Bmul | Bdiv | Bexp | Bldiv
   | Beq | Blt | Bgt | Ble | Bge | Bne
   | Blor | Bland | Blne
   | Bmin | Bmax
   | Batan2
;;

type label = string;;

type expression =
   | D_number of string
   | D_string of string
   | D_variable of string
   | D_parameter of int
   | D_accu of expression
   | D_unary of unop * expression
   | D_binary of binop * expression * expression
   | D_apply of expression * expression list
   | D_record_access of expression * label
   | D_paren of expression
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
