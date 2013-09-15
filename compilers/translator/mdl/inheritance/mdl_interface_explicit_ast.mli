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

open Ident;;
open Mdl_ast;;
open Mdl_deep_ast;;
open Mdl_basics_explicit_ast;;
open Mdl_configuration;;

(** Explicit interface definitions. *)

type explicit_block_interface_kind =
   | Ebik_primitive
   | Ebik_subsystem
   | Ebik_s_function
;;

type explicit_block_interface_parameters_table =
  (ident, deep_block_interface_parameter_type) Hash_table.t
;;

type explicit_block_interface = {
  ebi_source_block : block_source_block option;
  ebi_ports_description : explicit_ports_description;
  ebi_kind : explicit_block_interface_kind;
  ebi_parameters : explicit_block_interface_parameters_table;
}
;;

type explicit_block_interface_table =
  (explicit_block_type, explicit_block_interface) Hash_table.t
;;

type interface_name = string;;

type explicit_interface = {
  ei_name : interface_name;
  ei_table : explicit_block_interface_table;
  ei_version : interface_version;
  ei_source : file_name;
}
;;

type explicit_interfaces = explicit_interface list
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
