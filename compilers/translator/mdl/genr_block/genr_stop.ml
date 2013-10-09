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

open Mdl_block_types
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type Stop
;;

let scicos_block_type = scicos_block_type_for mdl_block_type;;

let genr block_id genr_info =

  let in_name = "in"
  and absi_name = "abs_value"
  and if_then_else_name = "if_then_else"
  and end_c_name = "end" in

  let zcr = Ss "0" in

  let in_port =
    Genr_utilities.in_port_in_scsm0 in_name 1 (0, 1) in
  let absi =
    let scicos_block_type = Sbt "ABS_VALUEi" in
    let nports = (1, 1) in
    Genr_utilities.
    add_block_body_in_scsm0 absi_name
      (genr_instructions_for_scicos_block_type scicos_block_type
         [
           Scicos_arg "zcr", Scicos_value zcr;
         ]
         [] blk0 genr_info)
      nports
      (1, 1) in
  let if_then_else =
    let scicos_block_type = Sbt "IFTHEL_f" in
    let nports = (1, 0) in
    Genr_utilities.
    add_block_body_in_scsm0 if_then_else_name
      (genr_instructions_for_scicos_block_type scicos_block_type
         [
           Scicos_arg "inh", Scicos_value (Ss "0");
           Scicos_arg "nmod", Scicos_value zcr;
         ]
         [] blk0 genr_info)
      nports
      (2, 1) in
  let end_c =
    let nports = (0, 0) in
    Genr_utilities.
    add_block_body_in_scsm0 end_c_name
      (genr_instructions_for mdl_block_type
         [
           Scicos_arg "tf", Scicos_value (Ss "0");
         ]
         [] blk0 genr_info)
      nports
      (2, 0) in

  let links = [
    Genr_utilities.
    add_link_in_scsm0 in_name 1 absi_name 1 [];
    add_link_in_scsm0 absi_name 1 if_then_else_name 1 [];
    add_event_link_in_scsm0 if_then_else_name 1 end_c_name 1 [];
  ] in

  let super_body = [
    in_port;
    absi;
    if_then_else;
    end_c;
    links;
  ] in

  super_block_in_scsm0 block_id super_body
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
