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

open Format;;
open Mbd_splice_ast;;

let rec pprint ppf = function
  | S_number n -> fprintf ppf "%s" n
  | S_string s -> fprintf ppf "%S" s
  | S_variable v -> fprintf ppf "%s" v
  | S_parameter p -> fprintf ppf "u%d" p
  | S_apply (e_f, e_args) ->
    fprintf ppf "%a(%a)"
    pprint e_f print_args e_args
  | S_unary (op, x) ->
    let op = Mbd_transl.string_of_unop op in
    fprintf ppf "%s(%a)" op pprint x
  | S_binary (op, x, y) ->
    if Mbd_transl.is_prefix_binop op
    then
      fprintf ppf "%s(%a, %a)"
        (Mbd_transl.string_of_binop op)
        pprint x
        pprint y
    else
      fprintf ppf "%a%s%a"
        pprint x
        (Mbd_transl.string_of_binop op)
        pprint y
  | S_record_access (e1, label) ->
    fprintf ppf "%a.%s"
      pprint e1
      label
  | S_paren e ->
    fprintf ppf "(%a)" pprint e
  | S_bracket e ->
    fprintf ppf "[%a]" pprint e
  | S_splice e ->
    fprintf ppf "splice (%a)"
      pprint e

and print_args ppf = function
  | [] -> ()
  | arg :: args ->
    pprint ppf arg;
    List.iter
      (function arg -> fprintf ppf ",%a" pprint arg)
      args
;;

let pstring_of_spliced_expression e =
  pprint Format.str_formatter e;
  Format.flush_str_formatter ();
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
