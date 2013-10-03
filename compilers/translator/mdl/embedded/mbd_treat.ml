(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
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

let get_config, set_config =
  let config = ref mbd_config in
  (fun () -> !config),
  (fun c -> config := c)
;;
let set_debug () = set_config debug_config;;

let parse lexbuf =
  Mbd_parser.expression Mbd_lexer.token lexbuf
;;

let parse_file efname =
  Path.with_explicit_in_file efname (fun ic ->
    let lexbuf = Lexing.from_channel ic in
    parse lexbuf)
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

let treat_file f = treat_ast (get_config ()) (fun () -> parse_file f)
;;

let treat_string s = treat_ast (get_config ()) (fun () -> parse_string s)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
