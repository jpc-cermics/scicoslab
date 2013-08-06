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

open Mbd_ast;;
open Mbd_deep_ast;;

let transl_error s =
  Printf.eprintf "transl: fatal error %s\n" s;
  failwith "transl"
;;

let unop_list = [
  "abs", Uabs;
  "acos", Uacos; "acosh", Uacosh;
  "asin", Uasin; "asinh", Uasinh;
  "atan", Uatan; "atanh", Uatanh;
  "ceil", Uceil;
  "cos", Ucos; "cosh", Ucosh;
  "exp", Uexp;
  "fabs", Uabs; "floor", Ufloor;
  "ln", Ulog; "log", Ulog; "log10", Ulog10;

  "sgn", Usign;
  "sign", Usign;
  "sin", Usin; "sinh", Usinh;
  "sqrt", Usqrt;

  "tan", Utan; "tanh", Utanh;

  "-", Uminus;
  "!", Ubang;
]
;;

let unop_table, unop_inv_table =
  let len = 2 * List.length unop_list + 1 in
  let t = Hashtbl.create len
  and xt = Hashtbl.create len in
  List.iter
    (fun (s, op) ->
     Hashtbl.add t s op;
     Hashtbl.add xt op s)
    unop_list;
  t, xt
;;

let unop_of_string s =
  try Hashtbl.find unop_table s
  with
  | Not_found -> failwith (Printf.sprintf "Unop %s was not found in tables." s); assert false
;;

let string_of_unop op =
  if op == Uminus then "negate" else
    try Hashtbl.find unop_inv_table op
    with
    | Not_found -> assert false
;;

let binop_list = [
  "+", Badd; "-", Bsub; "*", Bmul; "/", Bdiv; "^", Bexp;
  "&&", Band; "||", Bor;
  "==", Beq; "<", Blt; ">", Bgt; "<=", Ble; ">=", Bge; "!=", Bne;
  "atan2", Batan2; "hypot", Bhypot; "pow", Bpow; "power", Bpower;
  "rem", Brem;
]
;;

let is_prefix_binop = function
  | Badd | Bsub | Bmul | Bdiv | Bexp
  | Band | Bor
  | Bmin | Bmax
  | Beq | Blt | Bgt | Ble | Bge | Bne -> false
  | Batan2 | Bhypot | Bpow | Bpower | Brem -> true
;;

let binop_table, binop_inv_table =
  let len = 2 * List.length binop_list + 1 in
  let t = Hashtbl.create len
  and xt = Hashtbl.create len in
  List.iter
    (fun (s, op) ->
     Hashtbl.add t s op;
     Hashtbl.add xt op s)
    binop_list;
  t, xt
;;

let binop_of_string s =
  try Hashtbl.find binop_table s with
  | Not_found -> assert false
;;

let string_of_binop op =
  try Hashtbl.find binop_inv_table op with
  | Not_found -> assert false
;;

(*
let sci_op_table, sci_op_inv_table =
  let len = 2 * List.length sci_op_list + 1 in
  let t = Hashtbl.create len
  and xt = Hashtbl.create len in
  List.iter
    (fun (s, op) ->
       Hashtbl.add t s op;
       Hashtbl.add xt op s)
    sci_op_list;
  t, xt
;;

let sci_op_of_string s =
  try Hashtbl.find sci_op_table s with
  | Not_found -> assert false
;;

let string_of_sci_op op =
  try Hashtbl.find sci_op_inv_table op with
  | Not_found -> assert false
;;
*)

let transl_prefix_op op =
  let op =
    match op with
    | "!" -> "~"
    | op -> op in
  unop_of_string op
;;

let transl_infix_op op =
  let op =
    match op with
    | "&&" -> "&"
    | "||" -> "|"
    | "!=" -> "~="
    | op -> op in
  binop_of_string op
;;

let mk_uminus n =
  let len = String.length n in
  assert (len > 0);
  match n.[0] with
  | '-' -> Printf.sprintf "%s" (String.sub n 1 (len - 1))
  | '+' -> Printf.sprintf "-%s" (String.sub n 1 (len - 1))
  | _ -> Printf.sprintf "-%s" n
;;

let make_paren exp =
  match exp with
  | D_number s ->
    if String.length s = 0 then assert false else
    if s.[0] = '-' then D_paren exp else exp
  | D_string _ -> exp
  | D_variable _ -> exp
  | D_uparameter_paren _ -> exp
  | D_uparameter_bracket _ -> exp
  | D_parameter _ -> exp
  | D_unary (_, _)
  | D_binary (_, _, _)
  | D_apply (_, _) -> D_paren exp
  | D_record_access (_, _) -> exp
  | D_paren _ -> exp
;;

let transl_variable = function
  | "fabs" -> "abs"
  | "ln" -> "log"
  | "sgn" -> "sign"
  | op -> op
;;

let transl_parameter v = int_of_string v;;

let rec transl exp =
  match exp with
  | E_number n -> D_number n
  | E_string s -> D_string s
  | E_variable v -> D_variable (transl_variable v)
  | E_uparameter_paren e ->
    transl_uparameter_expr (fun e -> D_uparameter_paren e) (transl e)
  | E_uparameter_bracket e ->
    transl_uparameter_expr (fun e -> D_uparameter_bracket e) (transl e)
  | E_uparameter -> D_parameter 1
  | E_parameter v -> D_parameter (transl_parameter v)

  | E_unary ("+", x) -> transl x
  | E_unary ("-", E_number n) -> D_number (mk_uminus n)
  | E_unary (op, x) ->
    let x = transl x in
    D_unary (transl_prefix_op op, x)

  | E_binary (op, x, y) ->
    let x = transl x and y = transl y in
      begin match op with
      | "pow" | "power" ->
        D_binary (Bexp, make_paren x, make_paren y)
      | op -> D_binary (transl_infix_op op, x, y)
      end

  | E_apply (E_paren (E_record_access (e1, label)), e_args)
  | E_apply (E_record_access (e1, label), e_args) ->
    let _v =
      match e1 with
      | E_variable _ -> ()
      | E_number _
      | E_string _
      | E_uparameter_paren _
      | E_uparameter_bracket _
      | E_uparameter
      | E_parameter _
      | E_unary (_, _)
      | E_binary (_, _, _)
      | E_apply (_, _)
      | E_record_access (_, _)
      | E_paren _ ->
        transl_error
          (Printf.sprintf
             "illegal record access to field %s of a non \
              variable expression"
             label) in
    let e_args = List.map transl e_args in
    D_apply (D_record_access (transl e1, label), e_args)

  | E_apply (e_f, e_args) ->
    let e_f = transl e_f in
    let e_args = List.map transl e_args in
    D_apply (e_f, e_args)

  | E_record_access (e1, label) ->
    D_record_access (transl e1, label)
  | E_paren exp -> D_paren (transl exp)

and transl_uparameter_expr construct e =
  match e with
  | D_number n -> D_parameter (transl_parameter n)
  | D_paren (D_number _ as e) -> transl_uparameter_expr construct e
  | D_string _
  | D_variable _
  | D_uparameter_paren _
  | D_uparameter_bracket _
  | D_parameter _
  | D_unary (_, _)
  | D_binary (_, _, _)
  | D_apply (_, _)
  | D_record_access (_, _)
  | D_paren _ ->
    construct (e)
;;

let translate = transl;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
