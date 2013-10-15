(* [3] Spaces *)
let newline = '\n'

let white_space_char = ' ' | '\t' | '\r' | newline

let space = white_space_char +

(* [4] Names and Tokens *)
let decimal_digit = [ '0' - '9' ]
let hexadecimal_digit =
    decimal_digit
  | [ 'a' - 'f' 'A' - 'F' ]

let lowercase_alphabetic = [ 'a' - 'z' ]
let uppercase_alphabetic = [ 'A' - 'Z' ]

let inside_ident =
    lowercase_alphabetic
  | uppercase_alphabetic
  | decimal_digit
  | '_' | '-'

let name_start_char =
    [ ':' '_' ]
  | lowercase_alphabetic | uppercase_alphabetic
(* And also
   | [#xC0-#xD6] | [#xD8-#xF6] | [#xF8-#x2FF] | [#x370-#x37D] | [#x37F-#x1FFF]
   | [#x200C-#x200D] | [#x2070-#x218F] | [#x2C00-#x2FEF] | [#x3001-#xD7FF]
   | [#xF900-#xFDCF] | [#xFDF0-#xFFFD] | [#x10000-#xEFFFF]
*)

let name_in_char =
    name_start_char
  | decimal_digit
  | [ '-' '.' ]
(* And also
   | #xB7 | [#x0300-#x036F] | [#x203F-#x2040]
*)

(* [5] Name *)
name = name_start_char name_in_char*
(* In addition.
No name could start by xml in any case variant
(non name may match the regexp
   (('X'|'x') ('M'|'m') ('L'|'l')) name_in_char*
*)

(* [6] *)
let names = name (' ' name)*
(* [7] *)
let nm_token = name_in_char+
(* [8] *)
let nm_tokens = nm_token (' ' nm_token)*

(* Literals *)

(* Character Reference *)
(* [66] *)
let char_ref =
    "&#" decimal_digit+ ';'
  | "&#x" hexadecimal_digit+ ';'

(* Entity Reference *)

(* [67] *)
let entity_ref = '&' name ';'

(* [68] * *)

(* [69] *)
let pe_reference = '%' name ';'

(* [9] *)
(* A token *)
let entity_value =
    '\"' ([^ '%' '&' '\"'] | pe_reference | reference)* '\"'
  | '\'' ([^ '%' '&' '\''] | pe_reference | reference)* '\''

(* [10] *)
(* A token *)
let att_value =
    '\"' ([^ '<' '&' '\"' ] | reference)* '\"'
  | '\'' ([^ '<' '&' '\'' ] | reference)* '\''

(* [11] *)
let system_literal =
    '\"' [^ '\"']* '\"'
  | '\'' [^ '\'']* '\''

(* [12] *)
let pubid_literal =
    '\"' pubid_char* '\"'
  | '\'' pubid_char_not_quote* '\''

(* [13a] *)
let pubid_char_not_quote =
    [ ' ' '\r' '\n' 'a' - 'z' 'A' - 'Z' '0' - '9']
  | [ '-' '(' ')' '+' ',' '.' '/' ':' '=' '?' ';'
      '!' '*' '#' '@' '$ '_' '%']
(* [13] *)
let pubid_char = pubid_char_not_quote | '\''

(* Character Data *)

(* [14] *)
let not_lt_amp_char = [^ '<' '&' ]
let not_lt_amp_chars = [^ '<' '&' ]*

let cdata_start = "<![CDATA["
let cdata_end = "]]>"
(*
let cdata = (Char* - (Char* ']]>' Char*))

let char_data =
  not_lt_amp_chars - (not_lt_amp_chars cdata_end not_lt_amp_chars)
*)

(* 2.5 Comments *)
(* A token *)

(* [15] *)
let comment_start = "<!--"
let comment_end = "-->"

(* *)
rule token =
  | comment_start
    {
      reset_comment_buffer ();
      comment_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      comment lexbuf;
      begin match !comment_start_pos with
      | Some (start_pos, _) -> lexbuf.lex_start_p <- start_pos
      | _ -> assert false end;
      let s = get_stored_comment () in
      token_of_comment s
    }
  | cdata_start
    {
      reset_cdata_buffer ();
      cdata_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      cdata lexbuf;
      begin match !cdata_start_pos with
      | Some (start_pos, _) -> lexbuf.lex_start_p <- start_pos
      | _ -> assert false end;
      let s = get_stored_cdata () in
      token_of_cdata s
    }


and cdata = parse
  | cdata_start
    { match !cdata_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Invalid_cdata, start_pos, end_pos))
      | _ -> assert false }
  | cdata_end
    { () }
  | newline
    { store_cdata_char (Lexing.lexeme_char lexbuf 0);
      incr_line_num lexbuf;
      cdata lexbuf }
  | eof
    { match !cdata_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Unterminated_cdata, start_pos, end_pos))
      | _ -> assert false }
  | _
    { store_cdata_char (Lexing.lexeme_char lexbuf 0);
      cdata lexbuf }

(* Comment ::= "<!--" ((Char - '-') | ('-' (Char - '-')))* "-->" *)
and comment = parse
  | "--"
    { match !comment_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Invalid_comment, start_pos, end_pos))
      | _ -> assert false }
  | comment_end
    { () }
  | newline
    { store_comment_char (Lexing.lexeme_char lexbuf 0);
      incr_line_num lexbuf;
      comment lexbuf }
  | eof
    { match !comment_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Unterminated_comment, start_pos, end_pos))
      | _ -> assert false }
  | _
    { store_comment_char (Lexing.lexeme_char lexbuf 0);
      comment lexbuf }

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
