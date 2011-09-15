open Mdl_basics;;
open Mdl_basics_print;;
open Mdl_block_types;;
open Mdl_ast;;
open Mdl_block_types_print;;
open Mdl_ast_print;;
open Mdl_deep_ast;;
open Mdl_deep_ast_print;;
open Mdl_basics_explicit_ast;;
open Mdl_interface_explicit_ast;;
open Mdl_implementation_explicit_ast;;
open Mdl_explicit_ast;;
open Mdl_interface_explicit_ast_print;;
open Mdl_implementation_explicit_ast_print;;
(* Camlpp generated file *)

open Lib_pp;;
open Format;;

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
open Mdl_interface_explicit_ast;;

open Mdl_implementation_explicit_ast;;

let rec print_explicit_mdl_file = function
  | Explicit_model e ->
     printf "@[<1>(%s@ " "Explicit_model"; print_explicit_model e;
     printf ")@]"
  | Explicit_library e ->
     printf "@[<1>(%s@ " "Explicit_library"; print_explicit_model e;
     printf ")@]"
  | Explicit_interface e ->
     printf "@[<1>(%s@ " "Explicit_interface"; print_explicit_interface e;
     printf ")@]";;

(* End of Camlpp generated code *)
