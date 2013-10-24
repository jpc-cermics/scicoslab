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

let lex ppf lexbuf =
  let rec loop i =
    let token = Xml_lexer.token lexbuf in
    Format.fprintf ppf "token %d: %a@." i Xml_parser_print.print_token token;
    if token <> Xml_parser.Eof then
      loop (succ i) in
  loop 1
;;

let treat_lex_file ppf fname =
  let ic = Path.open_in fname in
  let lexbuf = Lexing.from_channel ic in
  lex ppf lexbuf
;;

let do_lex = Main_gen.do_phase "lex" treat_lex_file;;

let main_lex ppf = Arguments.main do_lex ppf;;

let parse ppf lexbuf =
  let document = Xml_parser.document Xml_lexer.token lexbuf in
  Xml_ast_print.print_document ppf document
;;

let treat_parse_file ppf fname =
  let ic = Path.open_in fname in
  let lexbuf = Lexing.from_channel ic in
  parse ppf lexbuf
;;

let do_parse = Main_gen.do_phase "parse" treat_parse_file;;

let main_parse ppf = Arguments.main do_parse ppf;;

main_parse Format.std_formatter;;

(*
 Local Variables:
  compile-command: "cd ..; ./make"
 End:
*)
