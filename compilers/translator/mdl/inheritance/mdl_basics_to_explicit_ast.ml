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

let bool_of_deep_value message = function
  | Deep_bool b -> b
  | Deep_string _
  | Deep_int _(*string*)
  | Deep_float _(*string*)
  | Deep_ident _(*ident*)
  | Deep_bindings _(*deep_bindings*)
  | Deep_vector _(*deep_list*)
  | Deep_matrix _(*deep_value_list*) ->
    explicit_error (Printf.sprintf "Unknown boolean for %s" message)
;;

let string_of_deep_value message = function
  | Deep_string s -> s
  | Deep_int _(*string*)
  | Deep_bool _(*bool*)
  | Deep_float _(*string*)
  | Deep_ident _(*ident*)
  | Deep_bindings _(*deep_bindings*)
  | Deep_vector _(*deep_value_list*)
  | Deep_matrix _(*deep_value_list*) ->
    explicit_error (Printf.sprintf "Unknown string for %s" message)
;;

let color_of_deep_value = string_of_deep_value "color";;

let natural_of_deep_value message = function
  | Deep_int s -> int_of_string s
  | Deep_bool _(*bool*)
  | Deep_float _(*string*)
  | Deep_string _(*string*)
  | Deep_ident _(*ident*)
  | Deep_bindings _(*deep_bindings*)
  | Deep_vector _(*deep_value_list*)
  | Deep_matrix _(*deep_value_list*) ->
    explicit_error (Printf.sprintf "Unknown natural for %s" message)
;;

let natural_list_of_deep_value message = function
  | Deep_vector deep_value_list ->
    List.map (natural_of_deep_value message) deep_value_list
  | Deep_bool _(*bool*)
  | Deep_float _(*string*)
  | Deep_int _(*string*)
  | Deep_string _(*string*)
  | Deep_ident _(*ident*)
  | Deep_bindings _(*deep_bindings*)
  | Deep_matrix _(*deep_value_list*) ->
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
