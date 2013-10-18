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
  Path.with_explicit_in_file_bin efname (fun ic ->
    let lexbuf = Lexing.from_channel ic in
    (fun () -> Xml_lexer.token lexbuf))
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
