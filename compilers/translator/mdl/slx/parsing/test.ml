open Lexing;;

open Tmp_ast;;
open Slx_lexer;;

let print_location loc =
  Printf.printf "at %d: %d: " loc.pos_lnum (loc.pos_cnum - loc.pos_bol)
;;

let print_token = function
  | EOF -> Printf.printf "EOF"
  | SLASH -> Printf.printf "SLASH"
  | EQUAL -> Printf.printf "EQUAL"
  | OPENING -> Printf.printf "OPENING"
  | CLOSING -> Printf.printf "CLOSING"
  | AUTOCLOSING -> Printf.printf "AUTOCLOSING"
  | QUOTE -> Printf.printf "QUOTE"
  | IDENT ident -> Printf.printf "IDENT %S" ident
  | ATTRIBUTE attribute -> Printf.printf "ATTRIBUTE %S" attribute
  | TEXT text -> Printf.printf "TEXT %S" text
;;

let test in_channel =
  with_token (fun token ->
    let ic = open_in "blockdiagram.xml" in
    let lexbuf = from_channel ic in
    let rec loop () =
      let t = token () lexbuf in
      print_location (lexeme_start_p lexbuf);
      print_token t;
      print_newline ();
      match t with
      | EOF -> ()
      | _ -> loop () in
    loop ())
;;

let main () =
  test stdin
;;

let _ =
  if not !Sys.interactive then
    ignore (main ())
;;
