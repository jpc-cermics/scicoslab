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

let parse lexbuf =
  try
    Mtlb_lexer.init ();
    let ast = Mtlb_parser.implementation_file Mtlb_lexer.token lexbuf in
    Parsing.clear_parser();
    ast
  with
  | Mtlb_lexer.Error(Mtlb_lexer.Unterminated_comment, _, _) as err -> raise err
  | Mtlb_lexer.Error(Mtlb_lexer.Unterminated_string, _, _) as err -> raise err
  | Mtlb_lexer.Error(_, _, _) as err -> raise err
  | Mtlb_syntaxerr.Error _ as err -> raise err
  | Parsing.Parse_error ->
      let loc1 =
        { Mtlb_location.loc_beg = lexbuf.Lexing.lex_start_p;
          Mtlb_location.loc_end = lexbuf.Lexing.lex_curr_p} in
      raise (Mtlb_syntaxerr.Error (Mtlb_syntaxerr.Other loc1))
;;

(* Parse a file *)

let parse_ic fname ic =
  let lexbuf = Lexing.from_channel ic in
  Mtlb_location.init lexbuf fname;
  parse lexbuf
;;

let parse_file fname =
  let efname = Path.find fname in
  let ic = Path.open_in_bin efname in
  let ast =
    try parse_ic fname ic
    with x -> close_in ic; raise x in
  close_in ic;
  ast
;;

(* Parse a string *)

let parse_string s =
  let lexbuf = Lexing.from_string s in
  Mtlb_location.init lexbuf (Printf.sprintf "<string: %s>" s);
  parse lexbuf
;;

let read_mtlb_file = parse_file;;
let read_mtlb_string = parse_string;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
