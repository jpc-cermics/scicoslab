(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: xml_to_ast.ml 4947 2011-09-20 21:27:50Z weis $ *)

open Xml_ast;;

let parse_prolog lexbuf = Xml_parser.prolog Xml_lexer.prolog lexbuf;;
let parse_element_after_prolog lexbuf =
  Xml_parser.element_after_prolog Xml_lexer.element lexbuf
;;
let parse_element lexbuf = Xml_parser.element Xml_lexer.element lexbuf;;

let empty_prolog = {
  xml_decl = None;
  xml_misc_star = [];
  xml_doc_type_decl = None;
  xml_misc_star_trailing = [];
}
;;

let parse_file efname =
  let ic = Path.open_explicit_in efname in
  let lexbuf = Lexing.from_channel ic in
  let start_token = Xml_lexer.start lexbuf in
  Format.eprintf "start token: %a@."
    Xml_lexer_types_print.print_start_document start_token;

  Path.close_in ic;
  let ic = Path.open_explicit_in efname in
  let lexbuf = Lexing.from_channel ic in

  let prolog, parse_element =
    match start_token with
    | Xml_lexer_types.Start_prolog ->
      parse_prolog lexbuf, parse_element_after_prolog
    | Xml_lexer_types.Start_element ->
      empty_prolog, parse_element in

  let element = parse_element lexbuf in
  { prolog = prolog; element = element; misc_star = []; }
;;

let read_xml_file efname =
  let document =  parse_file efname in
  prerr_endline (Format.asprintf "%a"
    Xml_ast_print.print_document document);
  failwith "read_xml_file not implemented"
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
