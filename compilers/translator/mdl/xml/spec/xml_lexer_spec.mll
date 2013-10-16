(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013-2013 INRIA                                          *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: xml_lexer.mll 6062 2013-09-29 20:02:17Z weis $ *)

{

(* Prelude part: this is pure Caml. *)

open Lexing;;
open Xml_parser;;

(** {6 Lexical errors} *)

type error =
   | Unterminated_pi
   | Illegal_pi_character of char
   | Invalid_recursive_cdata of char
   | Unterminated_cdata
   | Illegal_cdata_character of char
   | Illegal_escape of string
   | Invalid_double_dash_in_comment
   | Unterminated_comment
   | Invalid_name of string
(*   | Unterminated_string*)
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

(** {6 Keeping the internal buffer locations up to date} *)

let update_loc lexbuf fname line absolute chars =
  let pos = lexbuf.lex_curr_p in
  lexbuf.lex_curr_p <- {
    pos with
    pos_fname = fname;
    pos_lnum = if absolute then line else pos.pos_lnum + line;
    pos_bol = pos.pos_cnum - chars;
  }
;;

(** Add one to the current line counter of the file being lexed. *)
let incr_line_num lexbuf =
  update_loc lexbuf (Configuration.get_source_file ()) 1 false 0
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

(** {6 Lexing the comment tokens} *)
let initial_comment_buffer = String.create 256;;

let comment_buff = ref initial_comment_buffer
and comment_index = ref 0
;;

let comment_start_pos = ref None;;

let reset_comment_buffer () =
  comment_buff := initial_comment_buffer;
  comment_index := 0
;;

let store_comment_char c =
  if !comment_index >= String.length !comment_buff then begin
    let new_buff = String.create (String.length !comment_buff * 2) in
    String.blit
      !comment_buff 0 new_buff 0 (String.length !comment_buff);
    comment_buff := new_buff
  end;
  String.unsafe_set !comment_buff !comment_index c;
  incr comment_index
;;

let get_stored_comment () =
  let s = String.sub !comment_buff 0 !comment_index in
  comment_buff := initial_comment_buffer;
  s
;;

(** {6 Lexing the cdata tokens} *)
let initial_cdata_buffer = String.create 256;;

let cdata_buff = ref initial_cdata_buffer
and cdata_index = ref 0
;;

let cdata_start_pos = ref None;;

let reset_cdata_buffer () =
  cdata_buff := initial_cdata_buffer;
  cdata_index := 0
;;

let store_cdata_char c =
  if !cdata_index >= String.length !cdata_buff then begin
    let new_buff = String.create (String.length !cdata_buff * 2) in
    String.blit !cdata_buff 0
                new_buff 0 (String.length !cdata_buff);
    cdata_buff := new_buff
  end;
  String.unsafe_set !cdata_buff !cdata_index c;
  incr cdata_index
;;

let get_stored_cdata () =
  let s = String.sub !cdata_buff 0 !cdata_index in
  cdata_buff := initial_cdata_buffer;
  s
;;

(** {6 Lexing the pi tokens} *)
let initial_pi_buffer = String.create 256;;

let pi_buff = ref initial_pi_buffer
and pi_index = ref 0
;;

let pi_start_pos = ref None;;

let reset_pi_buffer () =
  pi_buff := initial_pi_buffer;
  pi_index := 0
;;

let store_pi_char c =
  if !pi_index >= String.length !pi_buff then begin
    let new_buff = String.create (String.length !pi_buff * 2) in
    String.blit !pi_buff 0
                new_buff 0 (String.length !pi_buff);
    pi_buff := new_buff
  end;
  String.unsafe_set !pi_buff !pi_index c;
  incr pi_index
;;

let get_stored_pi () =
  let s = String.sub !pi_buff 0 !pi_index in
  pi_buff := initial_pi_buffer;
  s
;;

(* Token construction *)
let token_of_comment s = COMMENT s;;

let token_of_cdata s = CDATA s;;

let not_x c = c <> 'x' && c <> 'X';;
let not_m c = c <> 'm' && c <> 'M';;
let not_l c = c <> 'l' && c <> 'L';;

let make_xml_name s start_pos end_pos =
  let len = String.length s in
  match len with
  | 0 -> assert false
  | 1 | 2  -> s
  | len ->
    if not_x s.[0] then s else
    if not_m s.[1] then s else
    if not_l s.[2] then s else
    raise (Error (Invalid_name s, start_pos, end_pos))
;;

let make_pi_target = make_xml_name;;

let token_of_pi target s =
  PI (make_pi_target target, s)
;;

let unquote_token s =
  let len = String.len v in
  assert (
    len >= 2 &&
    let c0 = v.[0] in
    c0 = v.[len - 1] &&
    (c0 = '\'' || c0 = '\"'));
  String.sub v 1 (len - 2)
;;

let token_of_version_info v = VERSION_INFO (unquote_token v);;

let token_of_encoding_decl enc = ENCODING_DECL (unquote_token enc);;

let token_of_sdd_decl v = SDD_DECL (unquote_token v);;

let token_of_ndata_decl nm = NDATA_DECL (make_xml_name nm);;

let token_of_doc_type_decl dt nm = DOC_TYPE_DECL (dt, make_xml_name nm);;

(* Decoding character references '&#[x]d+' *)
let char_of_char_ref s =
  let len = String.length s in
  assert (len >= 4);
  let num = "0" ^ String.sub s 2 (len - 3)
  (* We scan a numeric specification in string s
     - either 0xd+ (with d any hexadecimal digits)
     - or 0d+ (with d any decimal digits)
     according to char reference s (&#d+ or &#xd+). *)
  Scanf.sscanf num "%i" (fun i -> char_of_int i)
;;

}

(* [3] Spaces *)
let newline_char = '\n'
let tab_char = '\t'
let space_char = ' '
let return_char = '\r'

let white_space_char = space_char | tab_char | newline_char | return_char

let space = white_space_char +
let space_opt = space ?

(* The complete set of characters used in text. *)
let char =
    white_space_char
  | [ '\033' - '\255' ] (* all characters after space *)
(* In fact we should use:
   Any Unicode character, excluding the surrogate
   blocks, FFFE, and FFFF. *)

(* [4] Names and Tokens *)
let decimal_digit = [ '0' - '9' ]
let hexadecimal_digit =
    decimal_digit
  | [ 'a' - 'f' 'A' - 'F' ]

let lowercase_alphabetic = [ 'a' - 'z' ]
let uppercase_alphabetic = [ 'A' - 'Z' ]
let alphabetic = lowercase_alphabetic | uppercase_alphabetic

let inside_ident = '_' | '-' | alphabetic | decimal_digit

let name_start_char =
    [ ':' '_' ]
  | alphabetic
  | [ '\192' - '\214' ]
  | [ '\216' - '\246' ]
  | [ '\248' - '\255' ] (* Any character after '\248' *)
(* In fact we should use:
   | [#xC0-#xD6] | [#xD8-#xF6] | [#xF8-#x2FF] | [#x370-#x37D] | [#x37F-#x1FFF]
   | [#x200C-#x200D] | [#x2070-#x218F] | [#x2C00-#x2FEF] | [#x3001-#xD7FF]
   | [#xF900-#xFDCF] | [#xFDF0-#xFFFD] | [#x10000-#xEFFFF]
*)

let name_inside_char =
    name_start_char
  | decimal_digit
  | [ '-' '.' ]
  | '\183'
(* In fact we should also use:
   | [#x0300-#x036F] | [#x203F-#x2040]
*)

(* [5] Name *)
let name = name_start_char name_inside_char*
(* Side condition:
   no name could start by xml in any case variant
   (no name may match the regexp
   (('X'|'x') ('M'|'m') ('L'|'l')) name_in_char*
   This is check in function   
   make_xml_name
*)

let pi_target = name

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

(* [28a] *)
let decl_sep =
    pe_reference
  | space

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

ExternalID =
    "SYSTEM" space system_literal
  | "PUBLIC" space pubid_literal space system_literal

(* Character Data *)

(* [14] *)
let not_lt_amp_char = [^ '<' '&' ]
let not_lt_amp_chars = [^ '<' '&' ]*

(*
CDATA ::= (Char* - (Char* ']]>' Char* ))

let char_data =
  not_lt_amp_chars - (not_lt_amp_chars cdata_end not_lt_amp_chars)
*)

let xml_decl_start = "<?xml"
let pi_start = "<?"
let cdata_start = "<![CDATA["
let doc_type_decl_start = "<!DOCTYPE"
let s_tag_start = '<'
let e_tag_start = "</"
let element_decl_start = "<!ELEMENT"
let att_list_decl_start = "<!ATTLIST"
let entity_decl_start = "<!ENTITY"
let notation_decl_start = "<!NOTATION"
let include_sect_start = "<!["

let xml_decl_end = "?>"
let pi_end = xml_decl_end
let cdata_end = "]]>"
let doc_type_decl_end = '>'
let s_tag_end = doc_type_decl_end
let e_tag_end = doc_type_decl_end
let element_decl_end = doc_type_decl_end
let att_list_decl_end = doc_type_decl_end
let include_sect_end = "]]>"
let entity_decl_end = doc_type_decl_end
let notation_decl_end = doc_type_decl_end

[40]   	STag	   ::=   	'<' Name (Space Attribute)* Space? '>'	[WFC: Unique Att Spec]
[41]   	Attribute	   ::=   	Name Eq AttValue 	[VC: Attribute Value Type]
[42]   	ETag	   ::=   	'</' Name Space? '>'
[43]   	content	   ::=   	CharData? ((element | Reference | CDSect | PI | Comment) CharData?)*
[44]   	EmptyElemTag	   ::=   	'<' Name (Space Attribute)* Space? '/>'	[WFC: Unique Att Spec]

[52]   	AttlistDecl	   ::=   	'<!ATTLIST' Space Name AttDef* Space? '>'
[53]   	AttDef	   ::=   	Space Name Space AttType Space DefaultDecl

(* 2.5 Comments *)
(* A token *)

(* [15] *)
let comment_start = "<!--"
let comment_end = "-->"

let version_number = "1." decimal_digit+
let version_num =
    ('\'' version_number '\'')
  | ('\"' version_number '\"')

let eq = space_opt '=' space_opt

let enc_name_val =
  alphabetic
  (alphabetic | decimal_digit | [ '.' '_' '-' ])*
  (* Encoding name contains only Latin characters *)

let enc_name =
    '\'' enc_name_val '\''
  | '\"' enc_name_val '\"'

let yes_or_no = "yes" | "no"

let sdd_val =
    '\'' yes_or_no '\''
  | '\"' yes_or_no '\"'

(* Lexer *)
rule token =
    (* [25] *)
  | eq
    { EQ }
    (* [24]
       VersionInfo : SPACE 'version' EQ
         ("'" VersionNum "'" | '"' VersionNum '"')
    *)
  | space "version" eq (version_num as v)
    { token_of_version_info v }

  | space "encoding" eq (enc_name as encoding)
    { token_of_encoding_decl encoding }

  | space "standalone" eq (sdd_val as v)
    { token_of_sdd_decl v }

    (* [76] *)
  | space "NDATA" space (name as nm)
    { token_of_ndata_decl nm }

  | space
    { SPACE (Lexing.lexeme lexbuf) }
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
  | pi_start (pi_target as target)
    {
      reset_pi_buffer ();
      pi_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      pi lexbuf;
      begin match !pi_start_pos with
      | Some (start_pos, _) -> lexbuf.lex_start_p <- start_pos
      | _ -> assert false end;
      let s = get_stored_pi () in
      token_of_pi target s
    }
   | doc_type_start space (name as nm)
     {
       let dt = doc_type lexbuff in
       token_of_doc_type_decl dt nm
     }
   | xml_decl_start { XML_DECL_START }
   | xml_decl_end { XML_DECL_END }

[28b]
intSubset : (markupdecl | DeclSep)*
;

[29]
markupdecl :
  | elementdecl
  | AttlistDecl
  | EntityDecl
  | NotationDecl
  | PI
  | Comment [VC: Proper Declaration/PE Nesting]
;

[45]
elementdecl : "<!ELEMENT" Space Name Space contentspec Space? '>'
[VC: Unique Element Type Declaration]
[46]
contentspec := "EMPTY" | "ANY" | mixed | children
[51]
Mixed ::=
    '(' Space? "#PCDATA" (Space? '|' Space? Name)* Space? ")*"
  | '(' Space? "#PCDATA" Space? ')'

let start_mixed =
  Space? "#PCDATA" Space?

| '(' start_mixed ')'
  { Mixed }
| '(' start_mixed
  { mixed [] }
and mixed accu =
  | ")*" { Mixed_star (List.rev accu) }
  | '|' Space? (Name as nm)
    { Mixed_star (nm :: accu) }
  (*
  | eof { Unterminated_mixed }
  | c { Illegal_mixed_character c }
  *)
[47]
children ::= (choice | seq) ('?' | '*' | '+')?
[48]
cp ::= (Name | choice | seq) ('?' | '*' | '+')?
[49]
choice ::=
  '(' Space? cp (Space? '|' Space? cp)+ Space? ')'
[50]
seq ::=
  '(' Space? cp (Space? ',' Space? cp)* Space? ')'

and doc_type_decl external_id_opt int_subset_opt = parse
  | '>'
    { }

and pi = parse
  | pi_end
    { () }
  | newline
    { store_pi_char (Lexing.lexeme_char lexbuf 0);
      incr_line_num lexbuf;
      pi lexbuf }
  | eof
    { match !pi_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Unterminated_pi, start_pos, end_pos))
      | _ -> assert false }
  | char
    { store_pi_char (Lexing.lexeme_char lexbuf 0);
      pi lexbuf }
  | _
    { match !pi_start_pos with
      | Some (start_pos, end_pos) ->
        let c = Lexing.lexeme_char lexbuf 0 in
        raise (Error (Illegal_pi_character c, start_pos, end_pos))
      | _ -> assert false }

and cdata = parse
  | cdata_start
    { match !cdata_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Invalid_recursive_cdata, start_pos, end_pos))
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
  | char
    { store_cdata_char (Lexing.lexeme_char lexbuf 0);
      cdata lexbuf }
  | _
    { match !cdata_start_pos with
      | Some (start_pos, end_pos) ->
        let c = Lexing.lexeme_char lexbuf 0 in
        raise (Error (Illegal_cdata_character c, start_pos, end_pos))
      | _ -> assert false }

(* Comment ::= "<!--" ((Char - '-') | ('-' (Char - '-')))* "-->" *)
and comment = parse
  | "--"
    { match !comment_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Invalid_double_dash_in_comment, start_pos, end_pos))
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
