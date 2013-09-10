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

open Instructions
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_source_type "Compare To Constant"
;;

let scicos_block_type =
  scicos_block_type_for mdl_block_type
;;

let genr_comparison const block_id genr_info =

  let op = Genr_utilities.get_relop_value genr_info "relop"
  and zcr = Genr_utilities.get_zero_crossing_value genr_info
  and out_data_type = Genr_utilities.get_out_data_type_value genr_info in

  let in_port_name = "in"
  and out_port_name = "out"
  and constant_name = "constant"
  and relational_name = "relational" in

  let in_port = Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
  let out_port = Genr_utilities.out_port_in_scsm0 out_port_name 1 (2, 0) in
  let constant =
    let nports = (0, 1) in
    let scicos_block_type = Sbt "CONST_f" in
    Genr_utilities.
    add_block_body_in_scsm0 constant_name
      (genr_instructions_for_scicos_block_type scicos_block_type
         [Scicos_arg "C", Scicos_value const] [] Genr_utils.blk0 genr_info)
      nports
      (0, 1) in

  let relational =
    let nports = (2, 1) in
    let relational_body =
      let scicos_parameters =
        (Si "rule", op), [
        (Si "zcr", zcr);
        (Si "Datatype", out_data_type);
      ] in
      [
        Instantiate_block (Genr_utils.blk0, scicos_block_type);
        Set_block_parameters (Genr_utils.blk0, scicos_parameters);
      ] in

    add_block_body_in_scsm0 relational_name relational_body nports (1, 0) in

  let links = [
    Genr_utilities.
    add_link_in_scsm0 constant_name 1 relational_name 2 [];
    add_link_in_scsm0 in_port_name 1 relational_name 1 [];
    add_link_in_scsm0 relational_name 1 out_port_name 1 [];
  ] in

  let super_body = [
    in_port;
    out_port;
    constant;
    relational;
    links;
  ] in

  super_block_in_scsm0 block_id super_body
;;

let genr block_id genr_info =
  let const = Ss (get_value_string genr_info "const") in
  genr_comparison const block_id genr_info
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
