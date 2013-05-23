(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2009 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: lexer.mll 5306 2013-04-30 17:53:18Z weis $ *)

{

(* Prelude part: this is pure Caml. *)

open Lexing;;
open Embedded_parser;;

(** {6 Lexing errors} *)

type error =
   | Illegal_character of char
   | Illegal_escape of string
   | Unterminated_string
(** The various errors when lexing. *)
;;

exception Error of error * Lexing.position * Lexing.position;;

(** {6 Explaining lexing errors} *)

let report_error ppf = function
  | Illegal_character c ->
      Format.fprintf ppf "Illegal character (%C)" c
  | Illegal_escape s ->
      Format.fprintf ppf "Illegal escape (%S)" s
  | Unterminated_string ->
      Format.fprintf ppf "Unterminated string"
;;

(** {6 The keyword table} *)

let keyword_table = Hashtbl.create 42;;

List.iter
 (fun (kwd, tok) -> Hashtbl.add keyword_table kwd tok) [
  "if", IF;
  "then", THEN;
  "else", ELSE;
  "end", END;
]
;;

let token_of_lowercase_ident s =
  assert (String.length s > 0);
  try Hashtbl.find keyword_table s with
  | Not_found -> IDENT s
;;


let token_of_lowercase_prefix_symbol s =
  let length_s = String.length s in
  assert (length_s > 0);
  match s.[0] with
  | '~' -> TILDA_OP s
  | _ -> assert false
;;

let token_of_lowercase_infix_symbol s =
  let length_s = String.length s in
  assert (length_s > 0);
  let c = s.[0] in
  match c with
  | '.' ->
    begin match length_s with
    | 1 -> DOT_OP s
    | _ ->
      begin match s.[1] with
      | '\'' -> DOT_QUOTE_OP s
      | '^' -> DOT_HAT_OP s
      | '*' -> DOT_STAR_OP s
      | '/' -> DOT_SLASH_OP s
      | '\\' -> DOT_BACKSLASH_OP s
      | _ -> DOT_OP s
      end
    end
  | '^' -> HAT_OP s
  | '+' -> PLUS_OP s
  | '-' -> DASH_OP s
  | '*' ->
    begin match length_s with
    | 1 -> STAR_OP s
    | _ when s.[1] <> '*' -> STAR_OP s
    | _ -> STAR_STAR_OP s
    end
  | '/' -> SLASH_OP s
  | '\\' -> BACKSLASH_OP s
  | '%' -> PERCENT_OP s
  | '&' ->
    begin match length_s with
    | 1 -> AMPER_OP s
    | _ when s.[1] = '&' -> AMPER_AMPER_OP s
    | _ -> AMPER_OP s
    end
  | '|' ->
    begin match length_s with
    | 1 -> BAR_OP s
    | _ when s.[1] = '|' -> BAR_BAR_OP s
    | _ -> BAR_OP s
    end
  | '<' -> LT_OP s
  | '=' -> EQ_OP s
  | '>' -> GT_OP s
  | '!' ->
    begin match length_s with
    | 1 -> BANG_OP s
    | _ when s.[1] = '=' -> NE_OP s
    | _ -> BANG_OP s
    end
  | _ -> assert false
;;

(** {6 Keeping the internal buffer locations up to date} *)

let update_loc lexbuf fname line absolute chars =
  let pos = lexbuf.lex_curr_p in
  let new_fname =
    match fname with
    | None -> pos.pos_fname
    | Some s -> s in
  lexbuf.lex_curr_p <- {
    pos with
    pos_fname = new_fname;
    pos_lnum = if absolute then line else pos.pos_lnum + line;
    pos_bol = pos.pos_cnum - chars;
  }
;;

(** Add one to the current line counter of the file being lexed. *)
let incr_line_num lexbuf =
  update_loc lexbuf None 1 false 0
;;

(** {6 Lexing the string tokens} *)
let initial_string_buffer = String.create 256;;

let string_buff = ref initial_string_buffer
and string_index = ref 0
;;

let string_start_pos = ref None;;

let reset_string_buffer () =
  string_buff := initial_string_buffer;
  string_index := 0
;;

let store_string_char c =
  if !string_index >= String.length !string_buff then begin
    let new_buff = String.create (String.length !string_buff * 2) in
      String.blit !string_buff 0
                  new_buff 0 (String.length !string_buff);
      string_buff := new_buff
  end;
  String.unsafe_set !string_buff !string_index c;
  incr string_index
;;

let get_stored_string () =
  let s = String.sub !string_buff 0 !string_index in
  string_buff := initial_string_buffer;
  s
;;

let char_for_character = function
  | '\\' -> '\\'
  | '\"' -> '\"'
  | 'n' -> '\n'
  | 't' -> '\t'
  | 'b' -> '\b'
  | 'r' -> '\r'
  | c ->
    failwith
      (Printf.sprintf "polish: lexer error, unknown escaped character %C" c)
;;

}

(** The lexer: this is the pure ocamllex part. *)

let newline = ( '\n' | '\r' | "\r\n" )
let blank = [ ' ' '\t' '\012' ]
let comment_char = [^ '\n' '\r' ]
let comment_chars = comment_char*

(** {6 Floating point numbers} *)

let decimal_digit = [ '0'-'9' ]
let unsigned_decimal_literal = decimal_digit ( decimal_digit | '_' )*

let sign = [ '+' '-' ]

let decimal_literal = sign? unsigned_decimal_literal

let scientific_notation = [ 'e' 'E' 'd' 'D' ]

let unsigned_decimal_float_literal =
  unsigned_decimal_literal
  ('.' unsigned_decimal_literal* )?
  (scientific_notation decimal_literal)?

let float_literal = unsigned_decimal_float_literal

(** {6 Strings} *)
let escaped_character =
    "\\" [ '\\' '\"' 'n' 't' 'b' 'r' ]

(** {3 Identifiers} *)
let lowercase_alphabetic = [ 'a' - 'z' ]
let uppercase_alphabetic = [ 'A' - 'Z' ]

let inside_ident =
    lowercase_alphabetic
  | uppercase_alphabetic
  | decimal_digit
  | '_'

let lowercase_ident =
    lowercase_alphabetic inside_ident*
  | uppercase_alphabetic inside_ident*

let symbolic =
  [ '/' '\\' '%' '&' '|' '<' '=' '>' '^' ]

(** Characters that can start a lowercase infix symbol. *)
let start_lowercase_infix_symbolic =
    '*' | '.' | '^' | '!'
  | sign
  | symbolic

let inside_lowercase_infix_symbolic =
    start_lowercase_infix_symbolic
  | '\''

let start_lowercase_prefix_symbolic = [ '~' ]

(* Symbolic identifiers. *)
let lowercase_infix_symbol =
  start_lowercase_infix_symbolic inside_lowercase_infix_symbolic *
let lowercase_prefix_symbol =
  start_lowercase_prefix_symbolic symbolic*

(** {3 The main lexer. *)

rule token = parse
  | newline
    { incr_line_num lexbuf;
      token lexbuf }
  | blank +
    { token lexbuf }

  (* Numbers *)
  | float_literal
    { FLOAT (Lexing.lexeme lexbuf) }

  (* Strings *)
  | '\"'
    {
      reset_string_buffer ();
      string_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      string lexbuf;
      STRING (get_stored_string ())
    }

  (* Parameters *)
  | 'u' ([ '1' - '9' ] [ '0' - '9' ]*) ?
    { PARAM (Lexing.lexeme lexbuf) }

  (* Identifiers *)
  | lowercase_ident
    { token_of_lowercase_ident (Lexing.lexeme lexbuf) }

  (* Symbols (or symbolic idents) *)
  | lowercase_prefix_symbol
    { token_of_lowercase_prefix_symbol (Lexing.lexeme lexbuf) }
  | lowercase_infix_symbol
    { token_of_lowercase_infix_symbol (Lexing.lexeme lexbuf) }

  (* Usual simple tokens *)
  | '(' { LPAREN }
  | ')' { RPAREN }
  | '[' { LBRACKET }
  | ']' { RBRACKET }
  | '{' { LBRACE }
  | '}' { RBRACE }
  | ',' { COMMA }
  | '.' { DOT }
  | ';' { SEMI }
  | ":=" { COLON_EQUAL }
  | ':' { COLON }
  | '$' { DOLLAR }
  | '\'' { QUOTE }
  | "%" comment_chars newline
    { token lexbuf }
  | "//" comment_chars newline
    { token lexbuf }

  | eof { EOF }
  | _
    { raise
        (Error
           (Illegal_character
              (Lexing.lexeme_char lexbuf 0),
              lexbuf.lex_start_p,
              lexbuf.lex_curr_p)) }

and string = parse
  | '\"'
    { () }
  | escaped_character
    { store_string_char (char_for_character (Lexing.lexeme_char lexbuf 1));
      string lexbuf }
  | '\\' _
    { raise
        (Error
           (Illegal_escape (Lexing.lexeme lexbuf),
           lexbuf.lex_start_p,
           lexbuf.lex_curr_p)) }
  | eof
    { match !string_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Unterminated_string, start_pos, end_pos))
      | _ -> assert false }
  | _
    { store_string_char (Lexing.lexeme_char lexbuf 0);
      string lexbuf }

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
