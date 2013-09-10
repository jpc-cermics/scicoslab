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

val explicit_error : string -> 'a
;;

val bool_of_deep_value : string -> Mdl_deep_ast.deep_value -> bool
;;

val string_of_deep_value : string -> Mdl_deep_ast.deep_value -> string
;;

val color_of_deep_value : Mdl_deep_ast.deep_value -> string
;;

val natural_of_deep_value : string -> Mdl_deep_ast.deep_value -> int
;;

val natural_list_of_deep_value :
  string -> Mdl_deep_ast.deep_value -> int list
;;

val ports_of_deep_value : Mdl_deep_ast.deep_value -> int list
;;

val string_of_explicit_block_type :
  Mdl_basics_explicit_ast.explicit_block_type -> string
;;

val name_of_explicit_block_type :
  Mdl_basics_explicit_ast.explicit_block_type -> string
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)

