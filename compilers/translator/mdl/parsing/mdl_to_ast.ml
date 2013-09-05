(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

let read_mdl_file fname =
  let ic = Pervasives.open_in fname in
  let lexbuf = Lexing.from_channel ic in
  Mdl_parser.mdl_file Mdl_lexer.token lexbuf
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
