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

let read_mdl_file explicit_fname =
  Path.with_in_file explicit_fname (fun ic ->
    let lexbuf = Lexing.from_channel ic in
    Mdl_parser.mdl_file Mdl_lexer.token lexbuf)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
