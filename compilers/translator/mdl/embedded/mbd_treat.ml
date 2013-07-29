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

type config = {
  print_ast : bool;
  print_scope_ast : bool;
  print_transl_ast : bool;
  ppf : Format.formatter;
  eppf : Format.formatter;
}
;;

let mbd_config = {
  print_ast = false;
  print_scope_ast = false;
  print_transl_ast = false;
  ppf = std_formatter;
  eppf = err_formatter;
}
;;

let debug_config = {
  print_ast = true;
  print_scope_ast = true;
  print_transl_ast = true;
  ppf = std_formatter;
  eppf = err_formatter;
}
;;

let config = ref mbd_config;;
let set_debug () = config := debug_config;;

let parse lexbuf =
  Mbd_parser.expr Mbd_lexer.token lexbuf
;;

let parse_file fname =
  let ic = Path.open_in fname in
  let lexbuf = Lexing.from_channel ic in
  let ast = parse lexbuf in
  close_in ic;
  ast
;;

let parse_string s =
  let lexbuf = Lexing.from_string s in
  parse lexbuf
;;

let treat_ast config parse =

  let eppf = config.eppf in

  if config.print_ast then Format.fprintf eppf "@.Parsing:@.";
  let ast = parse () in
  if config.print_ast then
    Format.fprintf eppf "%a@." Mbd_ast_pprint.pprint ast;

  if config.print_scope_ast then Format.printf "@.Scoping:@.";
  let ast = Mbd_scoping.scope ast in
  if config.print_scope_ast then
    Format.fprintf eppf "%a@." Mbd_ast_pprint.pprint ast;

  if config.print_transl_ast then Format.printf "@.Translating:@.";
  let ast = Mbd_transl.translate ast in
  if config.print_transl_ast then
    Format.fprintf eppf "%a@." Mbd_deep_ast_pprint.pprint ast;

  ast
;;

let treat_file f = treat_ast !config (fun () -> parse_file f)
;;

let treat_string s = treat_ast !config (fun () -> parse_string s)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
