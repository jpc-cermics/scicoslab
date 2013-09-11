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
open Mdl_explicit_ast;;
open Mdl_split;;

let read_mdl_file fname =
  let edast = Mdl_to_explicit_ast.read_mdl_file fname in
  match edast with
  | Explicit_model explicit_model ->
    Explicit_model (split_model explicit_model)
  | Explicit_library explicit_model ->
    Explicit_model (split_library explicit_model)
  | Explicit_interface _explicit_interface_table as intf -> intf
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
