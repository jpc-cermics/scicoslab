(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: slx_lexer.mll 6019 2013-09-24 15:38:10Z cfranchi $ *)

{

(* Prelude part: this is pure Caml. *)

open Tmp_ast;;

open Say;;

let prefix_message message =
  (Printf.sprintf "slx_lexer: %s" message)
;;

let fatal_error message =
  Say.fatal_error (prefix_message message)
;;

let debug message =
  Say.debug (prefix_message message)
;;

let incr_line_num lexbuf = Lexing.new_line lexbuf;;

let char_for_entity = function
  | "&apos;" -> '\''
  | "&quot;" -> '\"'
  | "&amp;" -> '&'
  | "&lt;" -> '<'
  | "&gt;"-> '>'
  | "&#xA;"-> '\n'
  | entity ->
    fatal_error (Printf.sprintf "unknown XML entity %S" entity)
;;


let initial_string_buffer = String.create 256;;

let string_buff = ref initial_string_buffer
and string_index = ref 0
;;

(* let string_start_pos = ref None;; *)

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

let string_of_text text =
  let text_length = String.length text in
  let push_char, get_entity =
    let entity_buffer = Buffer.create 256 in
    let push_char c = Buffer.add_char entity_buffer c in
    let get_entity () =
      let s = Buffer.contents entity_buffer in
      Buffer.clear entity_buffer;
      s in
    push_char, get_entity in
  reset_string_buffer ();
  let rec loop i =
    if i < text_length then
      match text.[i] with
      | '&' ->
        push_char '&';
        loop_entity (succ i)
      | c ->
        store_string_char c;
        loop (succ i)
  and loop_entity i =
    if i < text_length then
      match text.[i] with
      | ';' ->
        push_char ';';
        let entity = get_entity () in
        let c = char_for_entity entity in
        store_string_char c;
        loop (succ i)
      | c ->
        push_char c;
        loop_entity (succ i)
    else
      fatal_error "non terminated entity" in
  loop 0;
  get_stored_string ()
;;

type lex_mode =
| Tag
| Node
;;

let current_mode = ref Node;;

}

let newline = '\n' | '\r' | "\r\n"
let blank = [ ' ' '\t' '\012' ]
let whites = [ ' ' '\t' ] *

let apos = '\''
let quote = '\"'
let opening = '<'
let closing = '>'
let slash = '/'
let amp = '&'

(* let entity = amp [^ ';' ] * ';' *)

let name_start_char = [':' 'A' - 'Z' '_' 'a' - 'z']
let name_char = name_start_char | ['-' '.' '0' - '9']
let name = name_start_char name_char *

(* let ident_char = [^ '/' '=' '\n' '\r' '\t' ' ' '\'' '\"' '<' '>' '&' ] *)
(* let ident = (ident_char | entity) + *)

let entity_ref = '&' Name ';'
let char_ref = "&#" ['0' - '9'] + ';'
  | "&#x" ['0' - '9' 'a' - 'f' 'A' - 'F'] + ';'

let reference = entity_ref | char_ref

(* Attribute   ::=   Name Eq AttValue  *)
let att_value = '\"' ([^ '<' '&' '\"' ] | reference) * '\"'
  | "'" ([^ '<' '&' '\'' ] | reference) * "\'"

(* let char_data = [^ '<' '&' ] * - ([^ '<' '&' ] * "]]>" [^ '<' '&' ] * ) *)
let char_data_start = [^ '<' '&' ]

 (* [^ '<' '&' ']'] * | (']' [^ ']']) | ("]]" [^ '>']) *)
 (* - ([^ '<' '&' ] * "]]>" [^ '<' '&' ] *\) *)

(* let text_node_char = [^ '\'' '\"' '<' '>' '&' ] *)
(* let text_node = (text_node_char | entity) + *)

let equal = '='

rule tag = parse
  | newline { incr_line_num lexbuf; tag lexbuf }
  | blank + { tag lexbuf }

  | slash
    {
      debug "SLASH";
      SLASH
    }
  | closing
    {
      current_mode := Node;
      debug "CLOSING";
      CLOSING
    }
  | equal
    {
      debug "EQUAL";
      EQUAL
    }
  | quote
    {
      reset_string_buffer ();
      attribute_value lexbuf;
      let s = get_stored_string () in
      debug "ATTRIBUTE";
      ATTRIBUTE s
    }

  | ident
    {
      debug "IDENT";
      IDENT (Lexing.lexeme lexbuf)
    }

  | eof
    {
      debug "EOF";
      EOF
    }

and node = parse
  | opening
    {
      current_mode := Tag;
      debug "OPENING";
      OPENING
    }

  | char_data_start
    {
      char_data lexbuf;
      let text = Lexing.lexeme lexbuf in
      let str = string_of_text text in
      debug "TEXT";
      TEXT str
    }

  | eof
    {
      debug "EOF";
      EOF
    }

and char_data = parse
  | ']'
    {
      char_data_got_bracket lexbuf
    }
  | 
  | c
    {
      store_data_char c;
      char_data lexbuf;
    }

  | eof
    {
      ()
    }

and char_data_got_bracket = parse
  | 

and attribute_value = parse
  | quote { () }
  | entity
    {
      let c = char_for_entity (Lexing.lexeme lexbuf) in
      store_string_char c;
      attribute_value lexbuf
    }
  | ident_char
    {
      let c = (Lexing.lexeme_char lexbuf 0) in
      store_string_char c;
      attribute_value lexbuf
    }

{

let with_token f =
  current_mode := Node;
  let token () =
    match !current_mode with
    | Tag -> tag
    | Node -> node in
  f token
;;

}

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
