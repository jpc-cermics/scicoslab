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
open Mbd_splice_ast;;

let un_splice exp =
  match exp with
  | S_splice exp -> exp
  | S_parameter _ -> exp
  | S_paren _ | S_bracket _ | S_record_access (_, _)
  | S_apply (_, _) | S_unary (_, _) | S_binary (_, _, _)
  | S_variable _ | S_number _ | S_string _ -> assert false
;;

let is_spliced exp =
  match exp with
  | S_splice _ -> true
  | S_paren _ | S_bracket _ | S_record_access (_, _)
  | S_apply (_, _) | S_unary (_, _) | S_binary (_, _, _)
  | S_parameter _ | S_variable _ | S_number _ | S_string _ -> false
;;

let rec splice exp =
  match exp with
  | D_number n -> S_splice (S_number n)
  | D_string s -> S_splice (S_string s)
  | D_variable v -> S_splice (S_variable v)
  | D_parameter i -> S_parameter i
  | D_unary (
      ( Uabs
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
      | Umin | Umax
      | Uminus
      | Ubang
      | Uor
      | Uround
      | Usign
      | Usin | Usinh
      | Usqrt
      | Utan | Utanh as op), x) ->
    let x = splice x in
    if is_spliced x
    then S_splice (S_unary (op, un_splice x))
    else S_unary (op, x)
  | D_binary (op, x, y) ->
    let x = splice x and y = splice y in
    if is_spliced x && is_spliced y
    then S_splice (S_binary (op, un_splice x, un_splice y))
    else S_binary (op, x, y)
  | D_apply (e_f, e_args) ->
    let e_f = splice e_f
    and e_args = List.map splice e_args in
    if is_spliced e_f then
      if List.for_all is_spliced e_args
      then S_splice (S_apply (un_splice e_f, List.map un_splice e_args))
      else S_apply (un_splice e_f, List.map un_splice e_args)
    else S_apply (e_f, List.map un_splice e_args)
  | D_record_access (e, label) ->
    let e = splice e in
    if is_spliced e
    then S_splice (S_record_access (un_splice e, label))
    else S_record_access (e, label)
  | D_bracket e ->
    let e = splice e in
    if is_spliced e
    then S_splice (S_bracket (un_splice e))
    else S_bracket e
  | D_paren e ->
    let e = splice e in
    if is_spliced e
    then S_splice (S_paren (un_splice e))
    else S_paren e
;;

let rec fully_un_splice exp =
  match exp with
  | S_splice exp -> exp
  | S_paren e -> S_paren (fully_un_splice e)
  | S_bracket e -> S_bracket (fully_un_splice e)
  | S_record_access (e1, e2) -> S_record_access (fully_un_splice e1, e2)
  | S_apply (e1, e2) ->
    S_apply (fully_un_splice e1, List.map fully_un_splice e2)
  | S_unary (e1, e2) -> S_unary (e1, fully_un_splice e2)
  | S_binary (e1, e2, e3) ->
    S_binary (e1, fully_un_splice e2, fully_un_splice e3)
  | S_parameter _ | S_variable _ | S_number _ | S_string _ -> exp
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
