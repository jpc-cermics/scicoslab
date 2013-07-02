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

type unop =
   | Uabs
   | Uacos | Uacosh
   | Uand
   | Uasin | Uasinh
   | Uatan | Uatanh
   | Ubang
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
   | Uround
   | Usign
   | Usin | Usinh
   | Usqrt
   | Utan | Utanh
;;

type binop =
   | Badd | Bsub | Bmul | Bdiv | Bexp | Bhypot | Brem
   | Beq | Blt | Bgt | Ble | Bge | Bne
   | Bor | Band
   | Bmin | Bmax
   | Bpow | Bpower
   | Batan2
;;

type expression =
   | D_number of string
   | D_string of string
   | D_variable of string
   | D_parameter of int
   | D_unary of unop * expression
   | D_binary of binop * expression * expression
   | D_apply of expression * expression list
   | D_record_access of expression * Mbd_ast.label
   | D_bracket of expression
   | D_paren of expression
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
