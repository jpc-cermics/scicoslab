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

(* From deep syntax to completely explicit inherited tree:
   - defaults sections are incorporated into values,
   - no more default sections in the resulting trees: all fields are explicit
     and checked with respect to various type or range constraints.
*)
open Mdl_ast;;
open Mdl_deep_ast;;
open Mdl_explicit_ast;;
open Mdl_interface_to_explicit_ast;;

let read_mdl_file fname =
  let dast = Mdl_to_deep_ast.read_mdl_file fname in
  match dast with
  | Deep_interface dis ->
    Configuration.set_source_file fname;
    Mdl_interface_to_explicit_ast.interface_to_explicit_ast dis
  | Deep_implementation ds ->
    let interfaces =
      Mdl_interface_to_explicit_ast.get_interfaces () in
    Configuration.set_source_file fname;
    Mdl_implementation_to_explicit_ast.implementation_to_explicit_ast
      interfaces ds
;;
