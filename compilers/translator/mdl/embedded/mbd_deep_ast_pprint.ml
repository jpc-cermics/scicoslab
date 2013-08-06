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
open Format;;

let print_unop ppf op =
  fprintf ppf "%s" (Mbd_transl.string_of_unop op)
;;

let print_binop ppf op =
  fprintf ppf "%s" (Mbd_transl.string_of_binop op)
;;

let rec pprint ppf = function
  | D_number n -> fprintf ppf "%s" n
  | D_string s -> fprintf ppf "%S" s
  | D_variable v -> fprintf ppf "%s" v
  | D_uparameter_paren i -> fprintf ppf "u (%a)" pprint i
  | D_uparameter_bracket i -> fprintf ppf "u [%a]" pprint i
  | D_parameter i -> fprintf ppf "u%d" i
  | D_apply (e_f, e_args) ->
    fprintf ppf "%a (%a)"
      pprint e_f print_args e_args
  | D_unary (op, x) ->
    fprintf ppf "%a (%a)"
      print_unop op
      pprint x
  | D_binary (op, x, y) when Mbd_transl.is_prefix_binop op ->
    fprintf ppf "%a (%a, %a)"
      print_binop op
      pprint x
      pprint y
  | D_binary (op, x, y) ->
    fprintf ppf "%a %a %a"
      pprint x
      print_binop op
      pprint y
  | D_record_access (e1, label) ->
    fprintf ppf "%a.%s"
      pprint e1
      label
  | D_paren e ->
    fprintf ppf "(%a)" pprint e

and print_args ppf = function
  | [] -> ()
  | arg :: args ->
    pprint ppf arg;
    List.iter (function arg -> fprintf ppf ", %a" pprint arg) args
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
