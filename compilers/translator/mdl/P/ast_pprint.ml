(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2009 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: print_ast.ml,v 1.4 2011-04-11 15:40:17 weis Exp $ *)

open Ast;;
open Format;;

let rec pprint ppf = function
  | E_colon -> fprintf ppf "%s" ":"
  | E_dollar -> fprintf ppf "%s" "$"
  | E_number n -> fprintf ppf "%s" n
  | E_matrix l -> fprintf ppf "[%a]" print_elems l
  | E_variable v -> fprintf ppf "%s" v
  | E_parameter v -> fprintf ppf "%s" v
  | E_if (cond, e_then, e_else) ->
    fprintf ppf "if_then_else (%a, %a, %a)"
    pprint cond pprint e_then pprint e_else
  | E_apply (e_f, e_args) ->
    fprintf ppf "%a (%a)"
    pprint e_f print_args e_args
  | E_unary (op, x) ->
    fprintf ppf "%s (%a)"
      op
      pprint x
  | E_binary (op, x, y) ->
    fprintf ppf "%a %s %a"
      pprint x
      op
      pprint y
  | E_paren e ->
    fprintf ppf "(%a)" pprint e
  | E_bracket e ->
    fprintf ppf "[%a]" pprint e
  | E_record_access (e1, label) ->
    fprintf ppf "%a.%s"
      pprint e1
      label

and print_args ppf = function
  | [] -> ()
  | arg :: args ->
    pprint ppf arg;
    List.iter (function arg -> fprintf ppf ", %a" pprint arg) args

and print_elems ppf = print_args ppf
;;

let rec print_command ppf = function
  | C_if (cond, c_then, c_else) ->
    fprintf ppf "if %a then %a; else %a; end"
    pprint cond print_command c_then print_command c_else
  | C_paren c ->
    fprintf ppf "(%a)" print_command c
;;

