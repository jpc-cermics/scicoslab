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

(* $Id$ *)

{

(* Prelude part: this is pure Caml. *)

open Mtlb_ast;;
open Mtlb_parser;;
open Lexing;;

(** {6 Lexing errors} *)

type error =
  | Illegal_character of char
  | Unterminated_comment
  | Unterminated_string
  | Test_error
;;

(** The various errors when lexing. *)

exception Error of error * Lexing.position * Lexing.position;;

let error (reason, start_p, curr_p) =
  raise (Error (reason, start_p, curr_p))
;;

(** {6 Explaining lexing errors} *)

let report_error ppf = function
  | Illegal_character c ->
      Format.fprintf ppf "Illegal character %C" c
  | Unterminated_comment ->
      Format.fprintf ppf "Unterminated comment"
  | Unterminated_string ->
      Format.fprintf ppf "Unterminated string"
  | Test_error -> Format.fprintf ppf "Test location\n"
;;

let report_lexical_error ppf = function
  | Error (r, sp, ep) ->
    let loc = Mtlb_location.mk_loc sp ep in
    Format.fprintf ppf
      "%a@.Lexical error: %a@."
      Mtlb_location.print loc
      report_error r
  | exn -> raise exn
;;

let debug = false;;

(* Push the character `c' back in the `lexbuf'.  Since ocamllex does not
   implement this functionality, I made it myself.  I used the `dump_lex'
   function above to track the internal state of the lexer and see how it
   was used and implemented push_back accordingly.  But since I'm not sure
   this reverse engineering process was 100% right, I left some assertions
   and the code of dump_lex above.
   This code will b0rk everything up if you push_back something different
   then what has been lexed by the last semantic action of ocamllex.  You
   were warned.
   from revcpp Quentin Hocquet   <mefyl@lrde.epita.fr>
   Benoit Sigoure    <tsuna@lrde.epita.fr>
 *)

let push_back lexbuf c =
  if debug then prerr_endline (Printf.sprintf "push back a character =[%s]\n" (String.make 1 c));
  let fail msg =
    print_string msg
  in
    if lexbuf.lex_curr_pos = 0 then
      (* The buffer was flushed so we need to really push back `c' in the
         buffer.  *)
      (lexbuf.lex_buffer <- (String.make 1 c) ^ lexbuf.lex_buffer;
       lexbuf.lex_buffer_len <- lexbuf.lex_buffer_len + 1);

    (* Now `c' is in the buffer, simply change the current positions.  *)
    (* Perform some sanity checks:
       1. The buffer_len can't be 0 since our `c' must still be in it.
       2. start_pos, curr_pos and last_pos must not be 0 since we're going
          to decrement them.
       3. Ditto for start_p.pos_cnum and curr_p.pos_cnum.
    *)
    if lexbuf.lex_buffer_len = 0
    then fail ("Assertion failed: lex_curr_pos = "
                ^ string_of_int lexbuf.lex_curr_pos
                ^ " and lex_buffer_len = 0");
    if lexbuf.lex_curr_pos <= 0
    then fail ("Assertion failed: lex_curr_pos <= 0");
    if lexbuf.lex_curr_p.pos_cnum <= 0
    then fail ("Assertion failed: lex_curr_p.pos_cnum <= 0");
    lexbuf.lex_curr_pos <- lexbuf.lex_curr_pos - 1;
    lexbuf.lex_last_pos <- lexbuf.lex_last_pos - 1;
    lexbuf.lex_curr_p <- { lexbuf.lex_curr_p with
      pos_cnum = lexbuf.lex_curr_p.pos_cnum - 1 }
;;
(* Push the string `s' back in the `lexbuf'.  The comments of push_back
   above also apply here.  You were warned.  *)

let push_back_strings lexbuf = function
  [] -> ()
  | elt::elts -> String.iter (push_back lexbuf) elt;
      List.iter (function arg -> String.iter (push_back lexbuf) arg) elts
;;

(* The table of keywords *)

let keyword_table =
  Hash_table.of_bindings [
  "break", BREAK;
  "case" , CASE;
  "catch", CATCH;
  "cleanup", CLEANUP;
  "continue", CONTINUE;
  "else", ELSE;
  "elseif", ELSEIF;
  "end", END;
  "endif", END; (* octave extension *)
  "endfor", END; (* octave extension *)
  "endwhile", END; (* octave extension *)
  "end_try_catch", END; (* octave extension *)
  "endswitch", END; (* octave extension *)
  "endfunction", END;
  "return", FUNC_RET;
  "for", FOR;
  "function", FUNCTION;
  "global", GLOBAL;
  "if", IF;
  "otherwise", OTHERWISE;
  "persistent", STATIC;
  "switch", SWITCH;
  "try", TRY;
  "unwind", UNWIND;
  "while", WHILE;
  "unwind_protect", UNWIND;
  "unwind_protect_cleanup" , CLEANUP;
  "end_unwind_protect", END;
  "do", DO; (* octave extension *)
  "until", UNTIL;(* octave extension *)
];;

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

(** Add number of newlines contained in string to the current line
    counter of the file being lexed. *)

let rec count_newlines s =
  let n = (String.length s) in
  if n = 0 then 0
  else
    let rest = count_newlines (String.sub s 1 (n -1)) in
    if s.[0] == '\n' then
      rest + 1
    else
      rest
;;

let incr_lines lexbuf str =
  let count = (count_newlines str) in
  update_loc lexbuf None count false 0
;;

(* debug *)

let show_location str lexbuf =
  let loc = Mtlb_location.mk_loc  lexbuf.lex_start_p lexbuf.lex_curr_p in
  Format.fprintf Format.std_formatter "%a@.Test Lexical error: %s %a@."
    Mtlb_location.print loc str report_error Test_error

(* To buffer string literals *)

let initial_string_buffer = String.create 256;;
let string_buff = ref initial_string_buffer;;
let string_index = ref 0;;

let reset_string_buffer () =
  string_buff := initial_string_buffer;
  string_index := 0;;

let store_string_char c =
  if !string_index >= String.length (!string_buff) then begin
    let new_buff = String.create (String.length (!string_buff) * 2) in
      String.blit (!string_buff) 0 new_buff 0 (String.length (!string_buff));
      string_buff := new_buff
  end;
  String.unsafe_set (!string_buff) (!string_index) c;
  incr string_index
;;

let get_stored_string () =
  let s = String.sub (!string_buff) 0 (!string_index) in
  string_buff := initial_string_buffer;
  s
;;

(* To store the position of the beginning of a string and comment *)
let string_start_pos = ref None;;
let comment_start_pos = ref None;;

(* to separate strings starting with ' from transpose .... *)

let is_transpose = ref false;;

let transpose_activate = function
 | IDENT x -> is_transpose := true; IDENT x
 | x -> is_transpose := false; x
;;

(* flag to decide if white spaces have meaning  *)

let flag = ref [ (false, false)];;
let push_flag x = flag := x :: !flag;;
let pop_flag () = if !flag <> [ (false, false) ] then flag := List.tl !flag;;

(* utility function for keywords and idents *)

let  mk_keyword_or_ident lexbuf s bl =
  if debug then prerr_endline  (Printf.sprintf "ident or key=[%s]\n" s);
  try
    let s1 = Hashtbl.find keyword_table s in
    let (x,_) = (List.hd !flag) in
    if x && s = "end" then push_back_strings lexbuf [bl];
    transpose_activate s1;
  with Not_found ->
    push_back_strings lexbuf [bl];
    transpose_activate (IDENT s)
;;


let check_wcmd = function
 | [] -> true
 | "par":: _ -> false
 | "accol":: _ -> false
 | "op":: _ -> false
 | _ -> true
;;

let test_wcmd str f =
  let lexbuf = Lexing.from_string str in
  let strl = f [] lexbuf in
  check_wcmd (List.rev strl)
;;

let print_lexemes = function
  | [] -> () 
  | elt::elts -> prerr_endline (Printf.sprintf  "%s\n" elt); 
      List.iter (function arg -> prerr_endline (Printf.sprintf  "%s" arg)) elts
;;

let split_wcmd str f =
  let lexbuf = Lexing.from_string (" " ^ str) in
  if debug then prerr_endline (Printf.sprintf "tosplit=[%s]\n" str);
  List.rev (f [] lexbuf)
;;


}

(* start of lexer rules *)

let blank = [' ' '\t' ]
let newline = blank* ['\n'] [' ' '\t' '\n']*

(* matlab line continuation *)

let continuation = blank * "..." [^ '\n']* '\n' +
let continuation2 = blank * '\\' '\n' (blank * '\n')* (blank *)
let blanks = (blank *) (continuation|continuation2)? (blank*)
let blanksp = ((blank+) (continuation|continuation2)? (blank*)|
              (blank *) (continuation|continuation2)? (blank+))


(* comments up to end of line, block comments are defined latter *)

let line_comment_oct = blanks '#' [^ '\n']*
let line_comment_mtlb =blanks ( "%\n" | '%' [^ '{' '\n'] [^ '\n']* )
let block_comment = "%{"

let lowercase = [ 'a' - 'z' '_' ]
let uppercase = [ 'A' - 'Z' ]
let ident = [ 'A' - 'Z' 'a' - 'z' '_' '$' ] (['0' - '9']|[ 'A' - 'Z' 'a' - 'z' '_' '$' ])*
let identchar = ['A' - 'Z' 'a' - 'z' '_' '$' ]
let digit = ['0' - '9']
let decimal_literal = digit+

(* numbers: take care that 1./ is 1 ./ *)

let float_literal =
  ((['0'-'9']+ ('.' ['0'-'9']*)? (['e' 'E' 'd' 'D'] ['+' '-']? ['0'-'9']+)?)
   |(('.' ['0'-'9']+)? (['e' 'E' 'd' 'D'] ['+' '-']? ['0'-'9']+)? ))
let imag_literal =
  ((['0'-'9']+ ('.' ['0'-'9']*)? (['e' 'E' 'd' 'D'] ['+' '-']? ['0'-'9']+)?'i')
   |(('.' ['0'-'9']+)? (['e' 'E' 'd' 'D'] ['+' '-']? ['0'-'9']+)?'i'))
let hexa = ('0'['x' 'X']['0'-'9' 'a'-'f' 'A'-'F']+)

(* extended affectations, no optional extra character here *)

let equal_ops = ('+'|'-'| '*'| '/' | '\\' | '^' | "**" )
let equal_ext = (equal_ops | '.' equal_ops | ("<<" | ">>" | '&'| '|') ) '='
let lhs_ext = "]" blanks equal_ext


(* affectations *)

let lhs = ("]"  blanks  '=')
let lhs_equal_equal = ("]" blanks  "==")

(* comma, semicolumn followed by continuation  *)

let comma = ","
let semicolumn = ";"

(* detect when space can be replaced by comma *)

let mat_blank = (blank +) (continuation)? (blank*)

(* unary + when inside matrix, comma to be inserted *)
let iscomma1 = mat_blank + '+' [^ ' ' '\t']
(* unary - when inside matrix, comma to be inserted *)
let iscomma2 = mat_blank + '-' [^ ' ' '\t']
(* unary ! or ~ * when inside matrix, comma to be inserted *)
let iscomma21 = mat_blank + ('!'|'~') [^ '=' ]
(* when inside matrix, comma to be inserted *)
let iscomma3 = mat_blank (identchar | '\"' | '\'' | digit | '@' )
let iscomma31 = mat_blank ('[' | '{' )
let iscomma4 = mat_blank ( '.'  digit )

(* used for word commands *)

let compare = "<" | "<=" | ">" | ">=" | "==" | "~=" | "!="

(* tokenizers *)

rule token = parse

| blanks ":" blanks
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     if debug then prerr_endline  "colon={}\n";
     if debug then prerr_endline (Printf.sprintf "[%s]" (Lexing.lexeme lexbuf));
     is_transpose := false; COLON;
   }
|  blank* (equal_ext as s) blanks
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     if debug then prerr_endline (Printf.sprintf  "equal_ext={%s}\n" s);
     is_transpose := false;
     EQUAL_EXT(s)
   }
| blank* "++" {is_transpose:= false; ADD_ADD }
| blank* "--" {is_transpose:= false; MINUS_MINUS }
| iscomma1 as s
    {
     incr_lines lexbuf s;
      (* a unary + after a blank *)
      is_transpose:= false;
      if debug then prerr_endline (Printf.sprintf  "comma1=[%s]\n" s);
      push_back lexbuf (String.get s ((String.length s) -1));
      let (mat,_) = (List.hd !flag) in
      if (mat) then
        (
         push_back lexbuf (String.get s ((String.length s) -2));
         COMMA)
      else
        ( ADD )
    }
| iscomma2 as s
    {
     incr_lines lexbuf s;
      (* a unary - after a blank *)
      is_transpose:= false;
      if debug then prerr_endline (Printf.sprintf  "comma2=[%s]\n" s);
      push_back lexbuf (String.get s ((String.length s) -1));
      let (mat,_) = (List.hd !flag) in
      if (mat) then
        (
         push_back lexbuf (String.get s ((String.length s) -2));
         COMMA)
      else
        MINUS
    }
| ( iscomma21 as s) (blanks as x)
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf); (* XXX: Pb si push_back *)
      (* a unary ! or ~  *)
      if debug then prerr_endline (Printf.sprintf  "comma21=[%s]\n" s);
      let (mat,_) = (List.hd !flag) in
      if (mat) then
        (
         push_back_strings lexbuf [x];
         push_back lexbuf (String.get s ((String.length s) -1));
         push_back lexbuf (String.get s ((String.length s) -2));
         COMMA)
      else
        (
         let s = (String.get s ((String.length s) -1)) in
         if (s= ' ' || s = '\t') then   (NOT)
         else
           ( push_back_strings lexbuf [x];
             push_back lexbuf s;
             NOT )
        )
    }
| iscomma3 as s
    {
     incr_lines lexbuf s;
      let c = (String.get s ((String.length s) -1)) in
      push_back lexbuf c;
      if debug then prerr_endline (Printf.sprintf  "comma3=[%s]\n" s);
      let (mat,_) = (List.hd !flag) in
      if c= '\'' then is_transpose:= false;
      if (mat) then
        (
          COMMA)
      else
        (
         SPACE
        )
    }
| (iscomma31 as s)
   {
     incr_lines lexbuf s;
     let c = (String.get s ((String.length s) -1)) in
     push_back lexbuf c;
     if debug then prerr_endline (Printf.sprintf  "comma31=[%s]\n" s);
     let (mat,_) = (List.hd !flag) in
     if c= '\'' then is_transpose:= false;
     if (mat) then
       ( COMMA)
     else
       (
        token lexbuf
       )
   }
| iscomma4 as s
    {
     incr_lines lexbuf s;
      if debug then prerr_endline (Printf.sprintf  "comma4=[%s]\n" s);
      push_back lexbuf (String.get s ((String.length s) -1));
      push_back lexbuf (String.get s ((String.length s) -2));
      let (mat,_) = (List.hd !flag) in
      if (mat) then
        (
          is_transpose:= false;COMMA)
      else
        (token lexbuf)
    }
| continuation as s
    {
     incr_lines lexbuf s;
     if debug then prerr_endline (Printf.sprintf  "continuation=[%s]\n" s);
     is_transpose:= false; token lexbuf
   }
| continuation2 as s
    {
     incr_lines lexbuf s;
     if debug then prerr_endline (Printf.sprintf  "continuation=[%s]\n" s);
     is_transpose:= false; token lexbuf }

| blanks ']'
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     if debug then prerr_endline  "rbracket\n"; is_transpose:= true; pop_flag();
     if debug then 
       (
	prerr_endline (Printf.sprintf  "pop_flag %d\n" (List.length !flag)); 
	if !flag = [(false,false)] then 
	  prerr_endline  "pop_flag is (false,false)\n"
	else
	  prerr_endline  "pop_flag is wrong\n");
     RBRACKET}
| blanks '}'
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     if debug then prerr_endline  "rbrace\n";   is_transpose:= true; pop_flag();
     RBRACE}

| (lowercase + as s)  (blanks as bl)
    {
     (* trying to insert a word command list *)
     incr_lines lexbuf bl;
     mk_keyword_or_ident lexbuf s bl;
    }

| ident as s
    {
     if debug then prerr_endline (Printf.sprintf  "ident=[%s]\n" s);
     transpose_activate (IDENT(Lexing.lexeme lexbuf))
    }

| newline (lowercase + as s) (blank+ as bl) ([^ '\n' ',' ';']+ as rest)
    {
     (* trying to insert a word command list *)
     if debug then prerr_endline (Printf.sprintf  "wlc tested=[%s,%s,%s]\n" s bl rest);
     if !flag <> [(false,false)] || Hashtbl.mem keyword_table s || not (test_wcmd rest wcmdl)
     then
       (
         (* a wcmd cannot be here *)
         if debug then prerr_endline  "not a wcmd\n";
         push_back_strings lexbuf (rest::bl::[s]);
         is_transpose:= false;
         incr_line_num lexbuf;
         match (List.hd !flag) with
         | (true,_)  -> NEWLINE_SEMICOLUMN
         | (_,true)  -> token lexbuf
         | (_,false) -> NEWLINE
        )
     else
       (
        incr_lines lexbuf (Lexing.lexeme lexbuf);
        if debug then prerr_endline (Printf.sprintf  "wlc found=[%s,%s]\n" s rest);
        NEWLINE_WCMD (s, split_wcmd rest split_wcmdl, Newline);
       )
   }

| blanks semicolumn blanks (lowercase + as s) (blank+ as bl) ([^ '\n' ',' ';']+ as rest)
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     (* trying to insert a word command list *)
     if debug then prerr_endline (Printf.sprintf  "wlc tested=[%s,%s,%s]\n" s bl rest);
     if !flag <> [(false,false)] || Hashtbl.mem keyword_table s || not (test_wcmd rest wcmdl)
     then
       (
         (* a wcmd cannot be here *)
         if debug then prerr_endline  "not a wcmd\n";
         push_back_strings lexbuf (rest::bl::[s]);
         is_transpose:= false;
         SEMICOLUMN
        )
     else
       (
        if debug then prerr_endline (Printf.sprintf  "wlc found=[%s,%s]\n" s rest);
        WCMD (s, split_wcmd rest split_wcmdl, Semi);
       )
   }
| blanks comma blanks (lowercase + as s) (blank+ as bl) ([^ '\n' ',' ';']+ as rest)
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     (* trying to insert a word command list *)
     if debug then prerr_endline (Printf.sprintf  "wlc tested=[%s,%s,%s]\n" s bl rest);
     if !flag <> [(false,false)] || Hashtbl.mem keyword_table s || not (test_wcmd rest  wcmdl)
     then
       (
         (* a wcmd cannot be here *)
         if debug then prerr_endline  "not a wcmd\n";
         push_back_strings lexbuf (rest::bl::[s]);
         is_transpose:= false;
         COMMA
        )
     else
       (
        if debug then prerr_endline (Printf.sprintf  "wlc found=[%s,%s]\n" s rest);
        WCMD(s, split_wcmd rest split_wcmdl,Comma);
       )
   }

| newline (ident as s) (blank+ as bl) ([^ '\n' ',' ';']+ as rest)
   {
    (* trying to insert a word command list *)
    if debug then prerr_endline (Printf.sprintf  "wlc tested=[%s,%s,%s]\n" s bl rest);
    if (!flag <> [(false,false)] || (test_wcmd rest wcmdl = false)) then
      (
       (* a wcmd cannot be here *)
       if debug then prerr_endline  "not a wcmd\n";
       incr_line_num lexbuf;
       push_back_strings lexbuf (rest::bl::[s]);
       is_transpose:= false;
       match (List.hd !flag) with
       | (true,_)  -> NEWLINE_SEMICOLUMN
       | (_,true)  -> token lexbuf
       | (_,false) -> NEWLINE
       )
    else
      (
       if debug then prerr_endline (Printf.sprintf  "wlc found=[%s,%s]\n" s rest);
       incr_lines lexbuf (Lexing.lexeme lexbuf);
       NEWLINE_WCMD(s,split_wcmd rest split_wcmdl,Newline);
      )
  }

| blanks semicolumn blanks  (ident as s) (blank+ as bl) ([^ '\n' ',' ';']+ as rest)
   {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
    (* trying to insert a word command list *)
    if debug then prerr_endline (Printf.sprintf  "wlc tested=[%s,%s,%s]\n" s bl rest);
    if (!flag <> [(false,false)] || (test_wcmd rest wcmdl = false)) then
      (
        (* a wcmd cannot be here *)
        if debug then prerr_endline  "not a wcmd\n";
        push_back_strings lexbuf (rest::bl::[s]);
        is_transpose:= false;
        SEMICOLUMN
       )
    else
      (
       if debug then prerr_endline (Printf.sprintf  "wlc found=[%s,%s]\n" s rest);
       WCMD(s,split_wcmd rest split_wcmdl,Semi);
      )
  }

|  blanks comma blanks  (ident as s) (blank+ as bl) ([^ '\n' ',' ';']+ as rest)
   {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
    (* trying to insert a word command list *)
    if debug then prerr_endline (Printf.sprintf  "wlc tested=[%s,%s,%s]\n" s bl rest);
    if (!flag <> [(false,false)] || (test_wcmd rest  wcmdl = false)) then
      (
        (* a wcmd cannot be here *)
        if debug then prerr_endline  "not a wcmd\n";
        push_back_strings lexbuf (rest::bl::[s]);
        is_transpose:= false;
        COMMA
       )
    else
      (
       if debug then prerr_endline (Printf.sprintf  "wlc found=[%s,%s]\n" s rest);
       WCMD(s,split_wcmd rest split_wcmdl,Comma);
      )
  }
| newline
    {
        incr_lines lexbuf (Lexing.lexeme lexbuf);
        if debug then  prerr_endline "a newline=[]\n";
        is_transpose:= false;
        match (List.hd !flag) with
        | (true,_)  -> NEWLINE_SEMICOLUMN
        | (_,true)  -> token lexbuf
        | (_,false) -> NEWLINE
    }

| decimal_literal  { is_transpose:= true; NUM(Lexing.lexeme lexbuf) }
| hexa             { is_transpose:= true; NUM(Lexing.lexeme lexbuf) }
| (['0'-'9']+ as num) ('.' '/')
    { is_transpose:= true;
      push_back lexbuf '/';
      push_back lexbuf '.';
      NUM(num) }
| float_literal    { is_transpose:= true; NUM(Lexing.lexeme lexbuf) }
| imag_literal     { is_transpose:= true; IMAG_NUM(Lexing.lexeme lexbuf) }
| "\""
    { reset_string_buffer();
      let string_istart = Lexing.lexeme_start lexbuf in
      let string_start = Some (lexbuf.lex_start_p, lexbuf.lex_curr_p) in
      string_start_pos := string_start;
      string lexbuf;
      lexbuf.Lexing.lex_start_pos <-
        string_istart - lexbuf.Lexing.lex_abs_pos;
      is_transpose:= true;
      let str = get_stored_string() in
      if debug then prerr_endline (Printf.sprintf  "string=[%s]\n" str);
      DQ_STRING (str);
    }

| block_comment
    {
      (* nested comments in matlab 7 and octave *)
      is_transpose:= false;
      reset_string_buffer();
      (* let string_istart = Lexing.lexeme_start lexbuf in *)
      let string_start = Some (lexbuf.lex_start_p, lexbuf.lex_curr_p) in
      string_start_pos := string_start;
      comment_start_pos := string_start;
      store_string_char('%');
      store_string_char('{');
      comment 0 lexbuf;
      (*
      lexbuf.Lexing.lex_start_pos <-
         string_istart - lexbuf.Lexing.lex_abs_pos;
       *)
      let str = get_stored_string() in
      if debug then prerr_endline (Printf.sprintf  "block_comment=[%s]\n" str);
      COMMENTS(str);
    }
| line_comment_mtlb as s
    {
      let s1 =
        (if (String.get s ((String.length s) -1)) = '\n' then
          ( push_back lexbuf '\n'; "%" )
        else s)   in
      if debug then prerr_endline (Printf.sprintf  "comment_mtlb={%s}\n" s1);
      is_transpose:= false;
      PCOMMENT(s1);
    }

| line_comment_oct as s
    {
      if debug then prerr_endline (Printf.sprintf  "comment_oct={%s}\n" s);
      is_transpose:= false;
      DCOMMENT(s);
    }

| blanks (lhs_equal_equal as s) blanks
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     (* close a lhs and == *)
     if debug then prerr_endline (Printf.sprintf  "lhs={%s}\n" s);
     pop_flag ();
     is_transpose:= false;
     RBRACKET_EQUAL  (* rajouter un nouvel opérateur *)
    }
| blanks (lhs as s ) blanks
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     (* close a lhs and = *)
     if debug then prerr_endline (Printf.sprintf  "lhs={%s}\n" s);
     pop_flag ();
     is_transpose:= false;
     RBRACKET_EQUAL
   }
| blanks (lhs_ext as s) blanks
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     if debug then prerr_endline (Printf.sprintf  "lhs_ext={%s}\n" s);
     pop_flag ();
     is_transpose:= false;
     RBRACKET_EQUAL_EXT(s)
   }
| blanks "(" blanks  {     incr_lines lexbuf (Lexing.lexeme lexbuf);
           is_transpose:= false; push_flag (false,true); LPAREN }
| blanks ")"  {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= true; pop_flag (); RPAREN }
| blanks "*" blanks as s
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; STARS((Star,s)) }
| blanks ".*" blanks as s {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; STARS((Dot_star,s)) }
| blanks '+' blanksp  {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; ADDW } (* this one is binary *)
| blanks "+" blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; ADD } (* this one can be unary *)
| blanks ".+" blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; DOT_ADD }
| blanks '-' blanksp    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; MINUSW }
| blanks "-" blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; MINUS }
| blanks ".-" blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; DOT_MINUS }
| blanks "--" {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; MINUS_MINUS }
| blanks "/" blanks as s {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; DIVS((Slash ,s))}
| blanks "./" blanks as s {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; DIVS((Dot_slash ,s))}
| blanks "\\" blanks as s {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; DIVS((Bslash ,s))}
| blanks ".\\" blanks as s {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; DIVS((Dot_bslash ,s))}
| blanks "^" blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; POW }
| blanks ".^" blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; DOT_POW }
| blanks semicolumn blanks
    {
     if debug then prerr_endline  "semi=[;]\n";
     incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; SEMICOLUMN }
| blanks comma blanks
    {
     if debug then prerr_endline  "comma=[,]\n";
     incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; COMMA }
| blanks "<"  blanks as s
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false;  COMPARE(Lt,s) }
| blanks "<=" blanks as s
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false;  COMPARE((Le,s)) }
| blanks ">"  blanks as s
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; COMPARE((Gt,s)) }
| blanks ">=" blanks as s
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; COMPARE((Ge,s)) }
| blanks "==" blanks as s
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; COMPARE((Eq,s)) }
| blanks ("~=" | "!=" ) blanks as s
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; COMPARE((Ne,s)) }
| blanks "=" blanks
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false;EQUAL}
| "!"  blanks
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; NOT } (* octave *)
| "~"  blanks
    {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; NOT } (* matlab *)
| ("[" blanks ) | ("[" newline)
   {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     if debug then prerr_endline (Printf.sprintf  "lbracket flag length=%d\n" (List.length !flag)); 
     is_transpose:= false; push_flag (true,false); LBRACKET
   }
| blanks "]"
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= true; pop_flag(); RBRACKET }
| ("{"  blanks ) | ("{" newline)
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     is_transpose:= false; push_flag (true,false); LBRACE }
| (blanks|newline) "}"
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     is_transpose:= true; pop_flag(); RBRACE }
| (blanks|newline) "||" blanks
    {
     incr_lines lexbuf (Lexing.lexeme lexbuf);
     is_transpose:= false; OR_OR
    }
| blanks "|"  blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; OR }
| blanks "&&" blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; AND_AND }
| blanks "&"  blanks {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; AND }
| blanks "@"  {incr_lines lexbuf (Lexing.lexeme lexbuf);is_transpose:= false; ATMARK }
| "'"
    {
     if !is_transpose then (
       if debug then prerr_endline  "quote\n";
       QUOTE )
     else
       (
         if debug then prerr_endline  "string start\n";
         reset_string_buffer();
         let string_istart = Lexing.lexeme_start lexbuf in
         let string_start = Some (lexbuf.lex_start_p, lexbuf.lex_curr_p) in
         string_start_pos := string_start;
         string_sq lexbuf;
         lexbuf.Lexing.lex_start_pos <-
           string_istart - lexbuf.Lexing.lex_abs_pos;
         is_transpose:= true;
         let str = get_stored_string() in
         if debug then prerr_endline (Printf.sprintf  "string={%s}\n" str);
         SQ_STRING (str);
        )
   }
| ".\'" { TRANSPOSE }
| "." (blank*) (ident as s)
  {
    if debug then prerr_endline (Printf.sprintf "dot={%s}\n" s);
    DOTIDENT(s)
  }
| "." blank*  { DOT }
| blank +     { SPACE }
| blank* eof  { EOF }
| _
    { error
        (Illegal_character (Lexing.lexeme_char lexbuf 0),
         lexbuf.lex_start_p,
         lexbuf.lex_curr_p) }

(* comments *)

and comment level = parse
  | "%}"
      {
        store_string_char('%');
        store_string_char('}');
        if debug then prerr_endline (Printf.sprintf  "comments (%d) end\n" level);
          if level = 0 then ()
        else comment (level-1) lexbuf
      }
  | "%{"
      {
       store_string_char('%');
       store_string_char('{');
       comment (level+1) lexbuf
      }

  | eof
    { match !comment_start_pos with
      | Some (start_pos, end_pos) ->
        error (Unterminated_comment, start_pos, end_pos)
      | _ -> assert false }

  | _
      { store_string_char(Lexing.lexeme_char lexbuf 0);
        comment level lexbuf }

(* strings with double quote *)

and string = parse  (* strings: a completer pour nsp *)
   '\"' '\"'
    { store_string_char('\"');
      store_string_char('\"');
      string lexbuf
    }
  |
    '\"'
      { (* stop *)  () }
  | '\\' ("\010" | "\013" | "\013\010") [' ' '\009'] *   (* octave string continuation *)
      { string lexbuf }
  | '\\' ['\\' '\"' '?' '\'' 'a' 'n' 't' 'b' 'r' 'v' 'f']
      {
        store_string_char(Lexing.lexeme_char lexbuf 0);
        store_string_char(Lexing.lexeme_char lexbuf 1);
        string lexbuf }
  | eof
    { match !string_start_pos with
      | Some (start_pos, end_pos) ->
        error (Unterminated_string, start_pos, end_pos)
      | _ -> assert false }

  | _
      { store_string_char(Lexing.lexeme_char lexbuf 0);
        string lexbuf }

(* strings with single quote *)

and string_sq = parse  (* strings: a completer pour nsp *)
  | "\'\'"
    { store_string_char('\'');store_string_char('\'');
      string_sq lexbuf
    }

  | '\''
      { (* stop *)
        () }
  | '\\' ("\010" | "\013" | "\013\010") [' ' '\009'] *
      { string_sq lexbuf }
  | eof
    { match !string_start_pos with
      | Some (start_pos, end_pos) ->
        error (Unterminated_string, start_pos, end_pos)
      | _ -> assert false }

  | _
      { store_string_char(Lexing.lexeme_char lexbuf 0);
        string_sq lexbuf }

(* rules for wcmdl :
 * this lexer is used by test_wcmd to check for
 * matlab word command lists
 *)

and wcmdl str_list = parse
| blank* '{' as s
    {
     if debug then prerr_endline (Printf.sprintf  "accol={%s}\n" s);
     wcmdl ( "accol" :: str_list ) lexbuf
   }
| blank* "(" as s
    {
     if debug then prerr_endline (Printf.sprintf  "par={%s}\n" s);
     wcmdl ( "par" :: str_list ) lexbuf
   }

| blank* ( compare as s ) blank*
    {
      if debug then prerr_endline (Printf.sprintf  "compare={%s}\n" s);
      wcmdl ( "op" :: str_list) lexbuf
    }
| blank* ( equal_ext as s) blank*
    {
     if debug then prerr_endline (Printf.sprintf  "equalext={%s}\n" s);
     wcmdl ( "op" :: str_list) lexbuf
    }

| blank* ( "=" as s ) blank*
    {
     if debug then prerr_endline (Printf.sprintf  "equal={%c}\n" s);
     wcmdl ( "op" :: str_list) lexbuf
    }
| _ as s
    {
     if debug then prerr_endline (Printf.sprintf  "misc={%c}\n" s);
     wcmdl ( "misc" :: str_list) lexbuf
    }
| eof { str_list  }

(* rules for split_wcmdl
 * this lexer is used by split_wcmd
 *)

and split_wcmdl str_list = parse
| blank+ '\"'
    {
      reset_string_buffer();
      let string_istart = Lexing.lexeme_start lexbuf in
      let string_start = Some (lexbuf.lex_start_p, lexbuf.lex_curr_p) in
      string_start_pos := string_start;
      wcmd_string lexbuf;
      lexbuf.Lexing.lex_start_pos <-
        string_istart - lexbuf.Lexing.lex_abs_pos;
      let str = get_stored_string() in
      split_wcmdl ( DQ(str) :: str_list) lexbuf;
    }

| blank+ '\''
    {
     reset_string_buffer();
     let string_istart = Lexing.lexeme_start lexbuf in
     let string_start = Some (lexbuf.lex_start_p, lexbuf.lex_curr_p) in
     string_start_pos := string_start;
     wcmd_string_sq lexbuf;
     lexbuf.Lexing.lex_start_pos <-
       string_istart - lexbuf.Lexing.lex_abs_pos;
     let str = get_stored_string() in
     if debug then prerr_endline (Printf.sprintf  "string={%s}\n" str);
     split_wcmdl ( SQ(str) :: str_list) lexbuf;
   }
| blank+ ([^ '\'' '\"'] as c)
    {
     reset_string_buffer();
     let string_istart = Lexing.lexeme_start lexbuf in
     let string_start = Some (lexbuf.lex_start_p, lexbuf.lex_curr_p) in
     string_start_pos := string_start;
     store_string_char c;
     wcmd_string_nd lexbuf;
     lexbuf.Lexing.lex_start_pos <-
       string_istart - lexbuf.Lexing.lex_abs_pos;
     let str = get_stored_string() in
     if debug then prerr_endline (Printf.sprintf  "string={%s}\n" str);
     split_wcmdl ( SQ(str) :: str_list) lexbuf;
    }

| _ as c
    {
     if debug then prerr_endline (Printf.sprintf  "lost={%c}\n" c);
     split_wcmdl str_list lexbuf
    }
| eof { str_list }

(* strings with double quote *) 

and wcmd_string = parse 
  | '\"' '\"'  { store_string_char('\"'); store_string_char('\"');  wcmd_string lexbuf  }
  | '\"'     { (* stop *)  () }
  | '\\' ("\010" | "\013" | "\013\010") [' ' '\009'] *   { wcmd_string lexbuf }
  | '\\' ['\\' '\"' '?' '\'' 'a' 'n' 't' 'b' 'r' 'v' 'f']
      { store_string_char(Lexing.lexeme_char lexbuf 1);   wcmd_string lexbuf }
  | eof  { (* stop *)  () }
  | _  { store_string_char(Lexing.lexeme_char lexbuf 0);  wcmd_string lexbuf }

(* strings with single *) 

and wcmd_string_sq = parse  (* strings: a completer pour nsp *) 
  | "\'\'"  { store_string_char('\'');  wcmd_string_sq lexbuf  }
  | '\''  { (* stop *)	() }
  | '\\' ("\010" | "\013" | "\013\010") [' ' '\009'] * { wcmd_string_sq lexbuf }
  | eof   {  (* stop *) () } 
  | _
      { store_string_char(Lexing.lexeme_char lexbuf 0);   wcmd_string_sq lexbuf }

(* up to next blank as str *) 

and wcmd_string_nd = parse 
  | (' ' | '\t') as c  {  push_back lexbuf c; ()}
  | eof   {  (* stop *) () } 
  | _  { store_string_char(Lexing.lexeme_char lexbuf 0);   wcmd_string_nd lexbuf }

{

(* zone for extra functions *)

let init () = is_transpose := false; flag := [ (false, false) ];;

(*

let main () =
  let cin =
    if Array.length Sys.argv > 1
    then open_in Sys.argv.(1)
    else stdin
  in
  let lexbuf = Lexing.from_channel cin in
  let str_list = wcmdl [] lexbuf in
  if (check_wcmd (List.rev str_list)) then 
    prerr_endline (Printf.sprintf  "wcmd ok\n"
  else	 
    prerr_endline (Printf.sprintf  "wcmd false\n";
  prerr_endline (Printf.sprintf  "%s" "res=\n";
  print_lexemes (List.rev str_list) 
  let _ = Printexc.print main ()

*)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)

}
