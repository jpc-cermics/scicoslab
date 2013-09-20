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

(** From explicit syntax to split syntax tree. *)
let read_mdl_file explicit_fname =
  let edast = Mdl_to_explicit_ast.read_mdl_file explicit_fname in
  Mdl_split.split_explicit_ast edast
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
