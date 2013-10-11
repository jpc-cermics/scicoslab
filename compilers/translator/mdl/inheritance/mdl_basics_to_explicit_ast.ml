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

(* From deep syntax to completely explicit inherited tree:
   - defaults sections are incorporated into values,
   - no more default sections in the resulting trees: all fields are explicit
     and checked with respect to various type constraints or range constraints.
*)
open Mdl_deep_ast;;
open Mdl_basics_explicit_ast;;

let explicit_error s =
  Say.fatal_error (
    Printf.sprintf "Inheritance: %s" s)
;;

let natural_of_deep_value = Mdl_ast_to_deep_ast.natural_of_deep_value;;

let bool_of_deep_value message = function
  | Mdl_deep_ast.Deep_bool bool -> bool
  | Mdl_deep_ast.Deep_string "on" -> true
  | Mdl_deep_ast.Deep_string "off" -> false
  | Mdl_deep_ast.Deep_float s
  | Mdl_deep_ast.Deep_int s
  | Mdl_deep_ast.Deep_string s ->
    explicit_error (Printf.sprintf
      "Wrong boolean for %s: %S is not a boolean"
      message s)
  | Mdl_deep_ast.Deep_ident _
  | Mdl_deep_ast.Deep_bindings _
  | Mdl_deep_ast.Deep_vector _
  | Mdl_deep_ast.Deep_matrix _ ->
    explicit_error (Printf.sprintf "Wrong boolean for %s" message)
;;

let string_of_deep_value message = function
  | Deep_string s -> s
  | Deep_int _
  | Deep_bool _
  | Deep_float _
  | Deep_ident _
  | Deep_bindings _
  | Deep_vector _
  | Deep_matrix _ ->
    explicit_error (Printf.sprintf "Unknown string for %s" message)
;;

let natural_list_of_deep_value message = function
  | Deep_vector deep_value_list ->
    List.map (natural_of_deep_value message) deep_value_list
  | Deep_bool _
  | Deep_float _
  | Deep_int _
  | Deep_string _
  | Deep_ident _
  | Deep_bindings _
  | Deep_matrix _ ->
    explicit_error (Printf.sprintf "Unknown value list for %s" message)
;;

let ports_of_deep_value = natural_list_of_deep_value "ports";;

let string_of_explicit_block_type = function
  | Explicit_block_type bt ->
    Printf.sprintf "(native) %S"
      (Mdl_block_types_print.string_of_block_type bt)
  | Explicit_block_source_type bst ->
    Printf.sprintf "(reference to sub-system or s-function) %S" bst
;;

let name_of_explicit_block_type = function
  | Explicit_block_type bt -> Mdl_block_types_print.string_of_block_type bt
  | Explicit_block_source_type bst -> bst
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
