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

let loop_tokens ppf lexbuf =
    let rec loop i =
      let token = Xml_lexer.token lexbuf in
      Format.fprintf ppf "token %d: %a@." i Xml_parser_print.print_token token;
      if token <> Xml_parser.Eof then
        loop (succ i) in
    loop 1
;;

let parse ppf lexbuf =
  let read_document = Xml_parser.document Xml_lexer.token lexbuf in
  Xml_ast_print.print_document ppf read_document
;;

let treat_file ppf fname =
  Path.with_in_file fname (fun ic ->
    let lexbuf = Lexing.from_channel ic in
    parse ppf lexbuf)
;;

let do_lex = Main_gen.do_phase "lex" treat_file;;

let main ppf = Arguments.main do_lex ppf;;

main Format.std_formatter;;

(*
 Local Variables:
  compile-command: "cd ..; ./make"
 End:
*)
