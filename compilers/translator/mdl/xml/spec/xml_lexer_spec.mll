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
   | Unterminated_att_value
   | Unknown_entity of string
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

(** {6 buffer creation functional} *)
let make_buffer size =
  let buffer = Buffer.create size in
  let store_char = Buffer.add_char buffer in
  let store_string = Buffer.add_string buffer in
  let get_buffer_contents () =
    let s = Buffer.contents buffer in
    Buffer.reset buffer;
    s in
  store_char, store_string, get_buffer_contents
;;
let make_lexing_buffer () = make_buffer 256;;

(** {6 Lexing the att_value tokens (strings or literals)} *)
let store_att_value_char, store_att_value_string, get_stored_att_value =
  make_lexing_buffer ()
;;

let att_value_start_pos = ref None;;

(** {6 Lexing the comment tokens} *)
let store_comment_char, store_comment_string, get_stored_comment =
  make_lexing_buffer ()
;;

let comment_start_pos = ref None;;

(** {6 Lexing the cdata tokens} *)
let store_cdata_char, store_cdata_string, get_stored_cdata =
  make_lexing_buffer ()
;;

let cdata_start_pos = ref None;;

(** {6 Lexing the pi tokens} *)
let store_pi_char, store_pi_string, get_stored_pi =
  make_lexing_buffer ()
;;

let pi_start_pos = ref None;;

(* Token construction *)
let token_of_att_value s = AttValue s;;

let token_of_comment s = Comment s;;

let token_of_cdata s = CData s;;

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

let token_of_name s start_pos end_pos =
  Name (make_xml_name s start_pos end_pos)
;;

let token_of_etag s start_pos end_pos =
  ETag (make_xml_name s start_pos end_pos)
;;

let token_of_stag_start s start_pos end_pos =
  STagStart (make_xml_name s start_pos end_pos)
;;

let make_pi_target = make_xml_name;;

let token_of_pi target s start_pos end_pos =
  PI (make_pi_target target start_pos end_pos, s)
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

let token_of_ndata_decl nm sp ep = NDATA_DECL (make_xml_name nm sp ep);;

let token_of_doc_type_decl dt nm sp ed =
  DOC_TYPE_DECL (dt, make_xml_name nm sp ep);;

(* Decoding entity references '&' name ';' *)
(* <!ENTITY lt     "&#38;#60;"> *)
(* <!ENTITY gt     "&#62;"> *)
(* <!ENTITY amp    "&#38;#38;"> *)
(* <!ENTITY apos   "&#39;"> *)
(* <!ENTITY quot   "&#34;"> *)
let char_of_entity_ref s start_pos end_pos =
  match s with
  | "&apos;" -> '\''
  | "&quot;" -> '\"'
  | "&amp;" -> '&'
  | "&lt;" -> '<'
  | "&gt;" -> '>'
  | name -> raise (Error (Unknown_entity name, start_pos, end_pos))
;;

(* Decoding character references '&#[x]d+;' *)
let char_of_char_ref s =
  let len = String.length s in
  assert (len >= 4);
  let num = "0" ^ String.sub s 2 (len - 3) in
  (* We scan a numeric specification in string s
     - either 0xd+ (with d any hexadecimal digits)
     - or 0d+ (with d any decimal digits)
     according to char reference s (&#d+ or &#xd+). *)
    (* FIXME: we should catch char_of_int errors
       in case of invalid character number *)
  Scanf.sscanf num "%i" (fun i -> char_of_int i)
;;

let token_of_char_ref s =
  CharRef (char_of_char_ref s)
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

(* All characters except '?' '>' *)
let char_but_gt_question =
    white_space_char
  | [ '\033' - '\061' (* omit '\062' or '>' and '\063' or '?' *)
      '\064' - '\255' ]

(* All characters except ']' '>' *)
let char_but_gt_right_bracket =
    white_space_char
  | [ '\033' - '\061' '\063' - '\092' ] (* omit '\062' or '>' *)
  | [ '\094' - '\255' ] (* omit '\093' or ']' *)

(* [4] Names and Tokens *)
let decimal_digit = [ '0' - '9' ]
let hexadecimal_digit = decimal_digit | [ 'a' - 'f' 'A' - 'F' ]

let lowercase_alphabetic = [ 'a' - 'z' ]
let uppercase_alphabetic = [ 'A' - 'Z' ]
let alphabetic = lowercase_alphabetic | uppercase_alphabetic
let alphanumeric = alphabetic | decimal_digit

let inside_ident = '_' | '-' | alphanumeric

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
let nm_token = name_inside_char+
(* [8] *)
let nm_tokens = nm_token (' ' nm_token)*

(* Literals *)

(* Entity Reference *)
(* [66] CharRef ::= 
     '&#' [0-9]+ ';'
   | '&#x' [0-9a-fA-F]+ ';'*)
let char_ref =
    "&#" decimal_digit+ ';'
  | "&#x" hexadecimal_digit+ ';'

(* [68] EntityRef ::= '&' Name ';' *)
let entity_ref = '&' name ';'

(* [69] *)
let pe_reference = '%' name ';'

(* [28a] *)
let decl_sep =
    pe_reference
  | space

(* [9] *)
(* A token *)
(* let entity_value = *)
(*     '\"' ([^ '%' '&' '\"'] | pe_reference | reference)* '\"' *)
(*   | '\'' ([^ '%' '&' '\''] | pe_reference | reference)* '\'' *)

(* [11] *)
let system_literal =
    '\"' [^ '\"']* '\"'
  | '\'' [^ '\'']* '\''

(* [13a] *)
let pubid_char_not_quote =
    [ ' ' '\r' '\n' 'a' - 'z' 'A' - 'Z' '0' - '9']
  | [ '-' '(' ')' '+' ',' '.' '/' ':' '=' '?' ';'
      '!' '*' '#' '@' '$' '_' '%']

(* [13] *)
let pubid_char = pubid_char_not_quote | '\''

(* [12] *)
let pubid_literal =
    '\"' pubid_char* '\"'
  | '\'' pubid_char_not_quote* '\''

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

let e_tag_stop = space_opt e_tag_end
let empty_tag_stop = space_opt '/' e_tag_end

let eq = space_opt '=' space_opt

(* [40]    STag       ::=          '<' Name (Space Attribute)* Space? '>'  [WFC: Unique Att Spec] *)
(* [43]    content    ::=          CharData? ((element | Reference | CDSect | PI | Comment) CharData?)* *)
(* [44]    EmptyElemTag       ::=          '<' Name (Space Attribute)* Space? '/>' [WFC: Unique Att Spec] *)

(* [52]    AttlistDecl        ::=          '<!ATTLIST' Space Name AttDef* Space? '>' *)
(* [53]    AttDef     ::=          Space Name Space AttType Space DefaultDecl *)

(* 2.5 Comments *)
(* A token *)

(* [15] *)
let comment_start = "<!--"
let comment_end = "-->"

let version_number = "1." decimal_digit+
let version_num =
    ('\'' version_number '\'')
  | ('\"' version_number '\"')

let enc_name_val =
  alphabetic
  (alphanumeric | [ '.' '_' '-' ])*
  (* Encoding name contains only Latin characters *)

let enc_name =
    '\'' enc_name_val '\''
  | '\"' enc_name_val '\"'

let yes_or_no = "yes" | "no"

let sdd_val =
    '\'' yes_or_no '\''
  | '\"' yes_or_no '\"'

(* Lexer *)
rule token = parse
    (* [10] AttValue ::=
              '"' ([^<&"] | Reference)* '"'
            | "'" ([^<&'] | Reference)* "'" *)
  | '\"'
    {
      att_value_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      att_value '\"' lexbuf;
      begin match !att_value_start_pos with
      | Some (start_pos, _) -> lexbuf.lex_start_p <- start_pos
      | _ -> assert false end;
      let s = get_stored_att_value () in
      token_of_att_value s
    }
  | '\''
    {
      att_value_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      att_value '\'' lexbuf;
      begin match !att_value_start_pos with
      | Some (start_pos, _) -> lexbuf.lex_start_p <- start_pos
      | _ -> assert false end;
      let s = get_stored_att_value () in
      token_of_att_value s
    }

  | name
    {
      token_of_name (Lexing.lexeme lexbuf) lexbuf.lex_start_p lexbuf.lex_curr_p
    }

    (* [42] ETag ::= '</' Name Space? '>' *)
  | e_tag_start (name as nm) e_tag_stop
    {
      token_of_etag nm lexbuf.lex_start_p lexbuf.lex_curr_p
    }
  | s_tag_start (name as nm)
    {
      token_of_stag_start nm lexbuf.lex_start_p lexbuf.lex_curr_p
    }

  | e_tag_stop
    {
      STagEnd
    }
  | empty_tag_stop
    {
      EmptyTagEnd
    }

    (* [25] *)
  | eq
    { Eq }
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

  (*   (\* [41]    Attribute  ::=   Name Eq AttValue *\) *)
  (* | (name as nm) eq (att_value as v) *)
  (*   { *)
  (*     Attribute (nm, v) *)
  (*   } *)


    (* [66] CharRef   ::=   '&#' [0-9]+ ';'
       | '&#x' [0-9a-fA-F]+ ';'*)

    (* [76] *)
  | space "NDATA" space (name as nm)
    { token_of_ndata_decl nm }

  | space
    { Space (Lexing.lexeme lexbuf) }
  | comment_start
    {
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
      pi_start_pos :=
        Some (lexbuf.lex_start_p, lexbuf.lex_curr_p);
      pi lexbuf;
      begin match !pi_start_pos with
      | Some (start_pos, _) -> lexbuf.lex_start_p <- start_pos
      | _ -> assert false end;
      let s = get_stored_pi () in
      token_of_pi target s lexbuf.lex_start_p lexbuf.lex_curr_p
    }
   | doc_type_decl_start space (name as nm)
     {
       let dt = doc_type lexbuff in
       token_of_doc_type_decl dt nm
     }
   | xml_decl_start { XML_DECL_START }
   | xml_decl_end { XML_DECL_END }

and doc_type_decl external_id_opt int_subset_opt = parse
  | '>'
    { }
and att_value att_end = parse
  | '\''
    {
      if att_end = '\'' then () else
        store_att_value_char (Lexing.lexeme_char lexbuf 0);
      att_value att_end lexbuf
    }
  | '\"'
    {
      if att_end = '\"' then () else
        store_att_value_char (Lexing.lexeme_char lexbuf 0);
      att_value att_end lexbuf
    }
  | newline_char
    {
      store_att_value_char (Lexing.lexeme_char lexbuf 0);
      incr_line_num lexbuf;
      att_value att_end lexbuf
    }
  | eof
    {
      match !att_value_start_pos with
      | Some (start_pos, end_pos) ->
        raise (Error (Unterminated_att_value, start_pos, end_pos))
      | _ -> assert false
    }
  | char_ref
    {
      let c = char_of_char_ref (Lexing.lexeme lexbuf) in
      store_att_value_char c;
      att_value att_end lexbuf
    }
  | entity_ref
    {
      let c =
        char_of_entity_ref
          (Lexing.lexeme lexbuf)
          lexbuf.lex_start_p lexbuf.lex_curr_p in
      store_att_value_char c;
      att_value att_end lexbuf
    }
  | '<' | '&'
    {
      match !att_value_start_pos with
      | Some (start_pos, end_pos) ->
        let c = Lexing.lexeme_char lexbuf 0 in
        raise (Error (Illegal_att_value_character c, start_pos, end_pos))
      | _ -> assert false
    }
  | char
    {
      store_att_value_char (Lexing.lexeme_char lexbuf 0);
      att_value lexbuf
    }
  | _
    {
      match !att_value_start_pos with
      | Some (start_pos, end_pos) ->
        let c = Lexing.lexeme_char lexbuf 0 in
        raise (Error (Illegal_att_value_character c, start_pos, end_pos))
      | _ -> assert false
    }

and pi = parse
  | pi_end
    { () }
  | newline_char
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
  | newline_char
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
  | newline_char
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

ExternalID =
    "SYSTEM" space system_literal
  | "PUBLIC" space pubid_literal space system_literal
*)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
