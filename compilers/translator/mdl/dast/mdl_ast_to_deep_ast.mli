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

(* From parse tree to deep syntax:
   - we perform various validity checks on the tree obtained from the parser,
   - we build explicit record representations of data instead of simple
     values with associated so-called property lists.
*)

val natural_of_deep_value : string ->
  Mdl_deep_ast.deep_value -> Mdl_basics.natural
;;

val deep_font : Mdl_basics.font -> Mdl_deep_ast.deep_font
;;

val default_deep_ports_description :
  Mdl_basics.natural -> Mdl_basics.natural ->
  Mdl_deep_ast.deep_ports_description
;;

val default_deep_block_parameter_defaults :
  Mdl_block_types.block_type -> Mdl_deep_ast.deep_block_parameter_defaults
;;

val simulink_file_to_deep_ast :
  Mdl_ast.simulink_file -> Mdl_deep_ast.deep_simulink_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
