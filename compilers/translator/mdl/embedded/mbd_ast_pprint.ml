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

(* $Id: ast_pprint.ml,v 1.1 2011-08-08 19:09:58 weis Exp $ *)

open Mbd_ast;;
open Format;;

let rec pprint ppf = function
  | E_number n -> fprintf ppf "%s" n
  | E_string n -> fprintf ppf "%S" n
  | E_variable v -> fprintf ppf "%s" v
  | E_parameter v -> fprintf ppf "%s" v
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
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
