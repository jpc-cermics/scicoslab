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

type parameter = int
;;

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
   | D_variable of Mbd_ast.variable_name
   | D_uparameter_paren of expression
   | D_uparameter_bracket of expression
   | D_parameter of parameter
   | D_unary of unop * expression
   | D_binary of binop * expression * expression
   | D_apply of expression * expression list
   | D_record_access of expression * Mbd_ast.label_name
   | D_paren of expression
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
