(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id: xml_to_tokens.ml 6095 2013-10-03 15:38:23Z cfranchi $ *)

let read_file efname =
  let ic = Path.open_explicit_in efname in
  let lexbuf = Lexing.from_channel ic in
  let start_token = Xml_lexer.start lexbuf in
  close_in ic;

  let ic = Path.open_explicit_in efname in
  let lexbuf = Lexing.from_channel ic in

  match start_token with
  | Xml_lexer_types.Start_prolog -> (fun () -> Xml_lexer.prolog lexbuf)
  | Xml_lexer_types.Start_element -> (fun () -> Xml_lexer.element lexbuf)
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
