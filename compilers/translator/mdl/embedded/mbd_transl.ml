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
  "floor", Ufloor;
  "log", Ulog; "log10", Ulog10;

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
  | Not_found -> assert false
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
  | Badd | Bsub | Bmul | Bdiv | Bexp | Band | Bor
  | Beq | Blt | Bgt | Ble | Bge | Bne
  | Bmin | Bmax -> false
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
  | D_parameter _ -> exp
  | D_unary (_, _)
  | D_binary (_, _, _)
  | D_apply (_, _) -> D_paren exp
  | D_record_access (_, _) -> exp
  | D_bracket _ -> exp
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
    | E_paren (E_paren e) -> transl (E_paren e)
    | E_bracket (E_bracket exp) -> transl (E_bracket exp)
    | E_number n -> D_number n
    | E_string s -> D_string s
    | E_variable v -> D_variable (transl_variable v)
    | E_parameter v -> D_parameter (transl_parameter v)
    | E_apply (E_parameter p, e_args)
    | E_apply (E_paren (E_parameter p), e_args) ->
      let p_idx = transl_parameter p in
      let e_args = List.map transl_parens e_args in
      begin match e_args with
      | [ D_number v; ]
      | [ D_bracket (D_number v); ] ->
        D_parameter (transl_parameter v)
      | _ ->
        let nargs = List.length e_args in
        transl_error
          (Printf.sprintf
             "illegal extraction of parameter %d with %d arguments"
             p_idx nargs)
      end

    | E_apply (E_variable v, e_args)
    | E_apply (E_paren (E_variable v), e_args) ->
      let name_f = transl_variable v in
      let e_f = D_variable name_f in
      let e_args = List.map transl_parens e_args in
      D_apply (e_f, e_args)

    | E_apply (E_paren (E_record_access (e1, label)), e_args)
    | E_apply (E_record_access (e1, label), e_args) ->
      let _v =
        match e1 with
        | E_variable _ -> ()
        | _ ->
          transl_error
            (Printf.sprintf
               "illegal record access to field %s of a non \
                variable expression"
               label) in
      let e_args = List.map transl_parens e_args in
      D_apply (D_record_access (transl e1, label), e_args)

    | E_apply (e_f, e_args) ->
      let e_f = transl_parens e_f in
      let e_args = List.map transl_parens e_args in
      D_apply (e_f, e_args)

    | E_unary ("+", x) -> transl x
    | E_unary ("-", E_number n) -> D_number (mk_uminus n)
    | E_unary (op, x) ->
      let x = transl_parens x in
      D_unary (transl_prefix_op op, x)

    | E_binary (op, x, y) ->
        let x = transl_parens x and y = transl_parens y in
        begin match op with
        | "pow" | "power" ->
          D_binary (Bexp, make_paren x, make_paren y)
        | op -> D_binary (transl_infix_op op, x, y)
        end
    | E_record_access (e1, label) ->
      D_record_access (transl e1, label)
    | E_bracket exp -> D_bracket (transl exp)
    | E_paren exp -> D_paren (transl exp)

  and transl_parens = function
    | E_paren e -> transl_parens e
    | e -> transl e
;;

let translate = transl;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
