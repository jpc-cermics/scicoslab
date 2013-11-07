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

(* $Id: main.ml 4947 2011-09-20 21:27:50Z weis $ *)

open Xml_ast;;

let lex_start ppf lexbuf =
  let token = Xml_lexer.start lexbuf in
  Format.fprintf ppf "start token: %a@."
    Xml_lexer_types_print.print_start_document token
;;

let lex_prolog ppf lexbuf =
  let rec loop i =
    let token = Xml_lexer.prolog lexbuf in
    Format.fprintf ppf "prolog token %d: %a@."
      i Xml_parser_print.print_token token;
    if token <> Xml_parser.Eof then
      loop (succ i) in
  loop 1
;;

let lex_element ppf lexbuf =
  let rec loop i =
    let token = Xml_lexer.element lexbuf in
    Format.fprintf ppf "element token %d: %a@." i Xml_parser_print.print_token token;
    if token <> Xml_parser.Eof then
      loop (succ i) in
  loop 1
;;

let treat_lex_file lex ppf fname =
  let ic = Path.open_in fname in
  let lexbuf = Lexing.from_channel ic in
  lex ppf lexbuf
;;

let treat_full_lex_file ppf fname =
  let ic = Path.open_in fname in
  let lexbuf = Lexing.from_channel ic in
  let start_token = Xml_lexer.start lexbuf in
  Format.eprintf "start token: %a@."
    Xml_lexer_types_print.print_start_document start_token;

  Path.close_in ic;
  let ic = Path.open_in fname in
  let lexbuf = Lexing.from_channel ic in

  match start_token with
  | Xml_lexer_types.Start_prolog ->
    lex_prolog ppf lexbuf;
    lex_element ppf lexbuf
  | Xml_lexer_types.Start_element ->
    lex_element ppf lexbuf
;;

let do_lex treat_lex_file =
  Main_gen.do_phase "lex" treat_lex_file
;;

let main_lex do_lex ppf = Arguments.main do_lex ppf;;

let main_start_lex = main_lex (do_lex (treat_lex_file lex_start));;
let main_prolog_lex = main_lex (do_lex (treat_lex_file lex_prolog));;
let main_element_lex = main_lex (do_lex (treat_lex_file lex_element));;
let main_full_lex = main_lex (do_lex (treat_full_lex_file));;

let parse_prolog lexbuf = Xml_parser.prolog Xml_lexer.prolog lexbuf;;
let parse_element_after_prolog lexbuf = Xml_parser.element_after_prolog Xml_lexer.element lexbuf;;
let parse_element lexbuf = Xml_parser.element Xml_lexer.element lexbuf;;

let empty_prolog = {
  xml_decl = None;
  xml_misc_star = [];
  xml_doc_type_decl = None;
  xml_misc_star_trailing = [];
}
;;

let parse_file fname =
  let ic = Path.open_in fname in
  let lexbuf = Lexing.from_channel ic in
  let start_token = Xml_lexer.start lexbuf in
  Format.eprintf "start token: %a@."
    Xml_lexer_types_print.print_start_document start_token;

  Path.close_in ic;
  let ic = Path.open_in fname in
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

let treat_parse_file ppf fname =
  let document = parse_file fname in
  Xml_ast_print.print_document ppf document
;;

let do_parse = Main_gen.do_phase "parse" treat_parse_file;;

let main_parse ppf = Arguments.main do_parse ppf;;

let main =
  let assoc_list = [
    "element_lex", main_element_lex;
    "full_lex", main_full_lex;
    "parse", main_parse;
    "prolog_lex", main_prolog_lex;
    "start_lex", main_start_lex;
  ] in
  try
    List.assoc (Filename.basename Sys.argv.(0)) assoc_list
  with
  | Not_found ->
    let message =  "use the virtual link file:" ^
      List.fold_left (fun x (y, _) -> x ^ " " ^ y) "" assoc_list in
    failwith message
;;

main Format.std_formatter;;

(*
 Local Variables:
  compile-command: "cd ..; . ./make"
 End:
*)
