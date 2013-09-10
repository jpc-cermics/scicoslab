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

open Mdl_basics_explicit_ast
open Mdl_implementation_explicit_ast
open Instructions
;;

type genr_info = {
  block_arguments : explicit_binding_table;
  block_bindings : explicit_binding_table;
  block_ports_description : explicit_ports_description;
  block_explicit_type : explicit_block_type;
  block_explicit_name : explicit_block_name;
}
;;

type block_translator = scicoslab_block_ident -> genr_info -> code;;

val add_translator : explicit_block_type -> block_translator -> unit
;;

val find_translator : explicit_block_type -> block_translator
;;

val translation_error : string -> 'a
;;

val print_block_identity : Format.formatter -> genr_info -> unit
;;
val block_identity : genr_info -> string
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
