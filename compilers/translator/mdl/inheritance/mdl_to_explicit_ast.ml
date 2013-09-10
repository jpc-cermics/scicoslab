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
     and checked with respect to various type or range constraints.
*)
open Mdl_deep_ast;;

let read_mdl_file fname =
  let dast = Mdl_to_deep_ast.read_mdl_file fname in
  match dast with
  | Deep_interface dis ->
(*    Configuration.set_source_file fname;*)
    Mdl_interface_to_explicit_ast.interface_to_explicit_ast dis
  | Deep_implementation ds ->
    let interfaces =
      Mdl_interface_to_explicit_ast.load_interfaces () in
(*    Configuration.set_source_file fname;*)
    Mdl_implementation_to_explicit_ast.implementation_to_explicit_ast
      interfaces ds
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
