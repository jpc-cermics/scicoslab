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

(** From explicit syntax to split syntax tree. *)
open Mdl_explicit_ast;;

let read_mdl_file fname =
  let east = Mdl_to_split_ast.read_mdl_file fname in
  match east with
  | Explicit_model explicit_model
  | Explicit_library explicit_model ->
    Model_to_code.compile_model explicit_model
  | Explicit_interface _explicit_interface_table ->
    Concat_list.list []
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
