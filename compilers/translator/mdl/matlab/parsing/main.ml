(***********************************************************************)
(*                                                                     *)
(*                           Matlab Parser                             *)
(*                                                                     *)
(*          J.Ph Chancelier, Enpc/Cermics                              *)
(*                                                                     *)
(*  Copyright 2012-2013,                                               *)
(*  Ecole Nationale des ponts et chaussées                             *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* Entry points in the parser *)

open Location;;
open Mtlb_ast;;

(* Skip tokens to the end of the phrase *)

let rec skip_phrase lexbuf =
  try
    match Mtlb_lexer.token lexbuf with
      Mtlb_parser.SEMICOLUMN | Mtlb_parser.EOF -> ()
    | _ -> skip_phrase lexbuf
  with
    | Mtlb_lexer.Error (Mtlb_lexer.Unterminated_comment, _, _) -> ()
    | Mtlb_lexer.Error (Mtlb_lexer.Unterminated_string, _, _) -> ()
    | Mtlb_lexer.Error(_,_,_) -> skip_phrase lexbuf

let maybe_skip_phrase lexbuf =
  if Parsing.is_current_lookahead Mtlb_parser.SEMICOLUMN
  || Parsing.is_current_lookahead Mtlb_parser.EOF
  then ()
  else skip_phrase lexbuf

(* Wrapping function around entry points *)

let parse lexbuf =
  try
    let ast = Mtlb_parser.implementation_file Mtlb_lexer.token lexbuf in
    Parsing.clear_parser();
    ast
  with
  | Mtlb_lexer.Error(Mtlb_lexer.Unterminated_comment, _, _) as err -> raise err
  | Mtlb_lexer.Error(Mtlb_lexer.Unterminated_string, _, _) as err -> raise err
  | Mtlb_lexer.Error(_, _, _) as err ->
      if "xx" = "" then skip_phrase lexbuf;
      raise err
  | Mtlb_syntaxerr.Error _ as err ->
      if "xx" = "" then maybe_skip_phrase lexbuf;
      raise err
  | Parsing.Parse_error | Mtlb_syntaxerr.Escape_error ->
      let loc1 =
        { Location.loc_beg = lexbuf.Lexing.lex_start_p;
          Location.loc_end = lexbuf.Lexing.lex_curr_p} in
      if "xx" = ""
      then maybe_skip_phrase lexbuf;
      raise(Mtlb_syntaxerr.Error(Mtlb_syntaxerr.Other loc1))

(* Parse a file *)

let parse_ic fname ic =
  let lexbuf = Lexing.from_channel ic in
  Mtlb_location.init lexbuf fname;
  parse lexbuf
;;

let parse_string s =
  let lexbuf = Lexing.from_string ic in
  Mtlb_location.init lexbuf (Printf.sprintf "<string: %s>" s);
  parse lexbuf
;;

let usage () =
  print_string ("Usage: " ^ Sys.argv.(0) ^ " <file>\n");
  flush stdout;
  failwith Sys.argv.(0)
;;

let inputfile = ref ""
;;

(* Pretty printing of ast *)

let parse_file fname =
  let ic = Path.open_in_bin fname in
  let ast =
    try parse_ic fname ic
    with x -> close_in ic; raise x in
  close_in ic;
  ast
;;

let m_2_nsp m_ast = m_ast;;

let translate_file ppf fname =
  let m_ast = parse_file fname in
  let nsp_ast = m_2_nsp m_ast in
  pp_nsp ppf nsp_ast;
;;

let translate_string s =
  let m_ast = parse_string s in
  let nsp_ast = m_2_nsp m_ast in
  let ppf = Format.str_formatter in
  pp_nsp ppf nsp_ast;
  Format.flush_str_formatter ()
;;

(* main function *)

let main () =
  let pp_mtlb_file ast =
    Myformat.set_margin 80;
    Myformat.printf "@[<h>%a@]@." Mtlb_ast_to_source.pp_nsp ast in

  try
    if Array.length Sys.argv < 2 then
      usage ()
    else
      inputfile := Sys.argv.(1);
    let ast = parse_file !inputfile in
    pp_mtlb_file ast.Ast_node.ast_desc;
    exit 0
  with x ->
    Mtlb_errors.report_error x;
    print_string "Quit with status 1\n";
    exit 1
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)



