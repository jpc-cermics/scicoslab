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

(* $Id$ *)

let read_mdl_file efname =
  Path.with_explicit_in_file efname (fun ic ->
    let lexbuf = Lexing.from_channel ic in
    efname, Mdl_parser.mdl_file Mdl_lexer.token lexbuf)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
