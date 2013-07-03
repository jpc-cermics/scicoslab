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

open Mbd_splice_ast;;

let rec mbd_exp
    ((accu_args : string list),
     (accu_ops : string list) as accu) = function
  | S_number n -> n :: accu_args, accu_ops
  | S_string _ -> assert false
  | S_variable v -> v :: accu_args, accu_ops
  | S_parameter v ->  accu_args, (string_of_int v) :: accu_ops
  | S_apply (e_f, e_args) ->
    mbd_exp (mbd_exp_args accu e_args) e_f
  | S_unary (op, x) ->
    let accu_args, accu_ops = mbd_exp accu x in
    accu_args, Mbd_transl.string_of_unop op :: accu_ops
  | S_binary (op, x, y) ->
    let accu_args, accu_ops =
      mbd_exp (mbd_exp accu x) y in
    accu_args, Mbd_transl.string_of_binop op :: accu_ops
  | S_record_access (e1, label) ->
    let accu_args, accu_ops = mbd_exp accu e1 in
    let accu_args, accu_ops = "tmp" :: accu_args, "bind" :: accu_ops in
    Printf.sprintf "tmp.%s" label :: accu_args,
    "eval" :: accu_ops
  | S_bracket e ->
    mbd_exp accu e
  | S_splice e ->
    let e = Mbd_splicing.fully_un_splice e in
    let arg = Mbd_splice_ast_pprint.pstring_of_spliced_expression e in
    arg :: accu_args, "eval" :: accu_ops
  | S_paren e ->
    mbd_exp accu e

and mbd_exp_args accu = function
  | [] -> accu
  | arg :: args ->
    mbd_exp_args (mbd_exp accu arg) args
;;

let mbd e =
  let accu_args, accu_ops = mbd_exp ([], []) e in
  List.rev accu_args, List.rev accu_ops
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
