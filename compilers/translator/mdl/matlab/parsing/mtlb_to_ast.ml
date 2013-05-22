(***********************************************************************)
(*                                                                     *)
(*                           ScicosLab                                 *)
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

(* $Id: source_to_ast.ml 836 2013-04-04 10:30:23Z weis $ *)

type 'a file_reader = {
  parse : (Lexing.lexbuf -> Mtlb_parser.token) -> Lexing.lexbuf -> 'a;
  print_ast : Format.formatter -> 'a -> unit;
  print_source : Myformat.formatter -> 'a -> unit;
}
;;

let read_source_lexbuf eppf ppf reader lexbuf =
  let debug, dump, trace =
    Configuration.get_debug_phase Bdl_configuration.Parsing,
    Configuration.get_dump_phase Bdl_configuration.Parsing,
    Configuration.get_trace_phase Bdl_configuration.Parsing in

  if debug then prerr_endline "Parsing";
  let token =
    if debug then
      (fun lexbuf ->
       let tok = Mtlb_lexer.token lexbuf in
       Format.fprintf eppf "%a@." Mtlb_parser_print.print_token tok;
       tok)
    else Mtlb_lexer.token in

  try
    let ast = reader.parse token lexbuf in
    if debug then prerr_endline "File parsed";
    if trace then begin
      Format.fprintf eppf "%a@." reader.print_ast ast;
    end;
    if dump then begin
      if debug then prerr_endline "Dumping parse tree";
      Myformat.fprintf ppf "%a@." reader.print_source ast;
    end;
    ast
  with
  | Mtlb_lexer.Error (_e, _pos_begin, _pos_end) as exn ->
    Mtlb_lexer.report_lexical_error ppf exn;
    exit 2;
  | Parsing.Parse_error
  | Parser_error.Error _ as exn ->
    Parser_error.report_parsing_error lexbuf eppf exn;
    exit 2;
;;

let read_source_file eppf ppf reader fname =
  let ic = Path.open_in_bin fname in
  let lexbuf = Lexing.from_channel ic in
  Location.init lexbuf fname;
  read_source_lexbuf eppf ppf reader lexbuf
;;

let implementation_file eppf ppf fname =
  let reader = {
    parse = Mtlb_parser.ast; (* XXX implementation_file; *)
    print_ast = Mtlb_ast_print.print_implementation_file Mtlb_ast_print.print_parsing;
    (* print_source = Ast_mtlb_to_source.pprint_implementation_file; *)
    print_source =  Mtlb_ast_to_source.print_ast1;
  } in
  read_source_file eppf ppf reader fname
;;

let file eppf ppf fname =
  let parse =
    (fun lexer lexbuf -> (Mtlb_parser.ast lexer lexbuf)) in 
  let reader = {
    parse = parse;
    print_ast = Mtlb_ast_print.print_implementation_file Mtlb_ast_print.print_parsing;
    print_source = Mtlb_ast_to_source.print_ast1;
  } in
  read_source_file eppf ppf reader fname
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
