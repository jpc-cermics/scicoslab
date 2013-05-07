(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2011 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: genr_abs.ml 4552 2011-04-07 16:58:16Z weis $ *)

open Mdl_block_types
open Concat_list
open Instructions
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type Merge
;;

let scicos_block_type = scicos_block_type_for mdl_block_type;;

let genr block_id desc =

  let inputs =
    Genr_utilities.get_value_string desc "Inputs"
  and initial_output =
    Genr_utilities.get_value_string desc "InitialOutput"
  and allow_unequal_input_port_widths =
    Genr_utilities.get_value_bool desc "AllowUnequalInputPortWidths"
  and input_port_offsets =
    Genr_utilities.get_value_string desc "InputPortOffsets" in

  if initial_output <> "[]" then
  Say.warning (Printf.sprintf
    "Merge block translation: initial output is not supported");
  if allow_unequal_input_port_widths then
  Say.warning (Printf.sprintf
    "Merge block translation: \
     AllowUnequalInputPortWidths is not supported");
  if input_port_offsets <> "[]" then
  Say.warning (Printf.sprintf
    "Merge block translation: InputPortOffsets is not supported");

  let scicos_parameters = (Si "nin", Sv inputs), [ ] in

  list [
    Instantiate_block (block_id, scicos_block_type);
    Set_block_nin (block_id, int_of_string inputs);
    Set_block_parameters (block_id, scicos_parameters);
  ]
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
