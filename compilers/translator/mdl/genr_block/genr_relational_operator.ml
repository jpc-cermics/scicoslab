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
open Genr_utilities
open Genr_block
;;

   let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type RelationalOperator
;;

let scicos_block_type = scicos_block_type_for mdl_block_type;;

let genr block_id genr_info =

  let op = Genr_utilities.get_relop_value genr_info "Operator"
(*  and input_same_data_type = get_value genr_info "InputSameDT" *)
  and zcr = Genr_utilities.get_zero_crossing_value genr_info
  and out_data_type = Genr_utilities.get_out_data_type_value genr_info
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  let in1_name = "in1"
  and in2_name = "in2"
  and out_name = "out"
  and relational_op_name = "relational_op"
  and convert_name = "convert" in

  let in_port1 = Genr_utilities.in_port_in_scsm0 in1_name 1 (0, 1) in
  let in_port2 = Genr_utilities.in_port_in_scsm0 in2_name 2 (0, 0) in
  let out_port = Genr_utilities.out_port_in_scsm0 out_name 1 (4, 1) in

  let inherit_data_type = Instructions.Ss "-1" in

  let relational_op =
    Genr_utilities.relational_op_in_scsm0
      relational_op_name op zcr inherit_data_type (2, 1) in

  let convert =
    let saturation = Ss "0" in
    Genr_utilities.convert_in_scsm0
      convert_name out_data_type saturation (3, 1) in

  let inside_super_body =
    match sample_time with
    | Ss "-1" | Instructions.Sv "-1" ->

      let links = [
        Genr_utilities.
        add_link_in_scsm0 in1_name 1 relational_op_name 1 [];
        add_link_in_scsm0 in2_name 1 relational_op_name 2 [];
        add_link_in_scsm0 relational_op_name 1 convert_name 1 [];
        add_link_in_scsm0 convert_name 1 out_name 1 [];
      ] in

      [
        links;
      ]

    | Ss _ | Sv _ ->

      let sample_clock_name = "sample_clock"
      and samphold1_name = "samphold1"
      and samphold2_name = "samphold2"
      and clock_split_name = "clock_split" in

      let sample_clock =
        sample_clock_in_scsm0 sample_clock_name sample_time (2, 3) in
      let samphold1 =
        samphold_in_scsm0 samphold1_name inherit_data_type (1, 1) in
      let samphold2 =
        samphold_in_scsm0 samphold2_name inherit_data_type (1, 0) in
      let clock_split = split_in_scsm0 clock_split_name (2, 2) in

      let links = [
        Genr_utilities.
        add_link_in_scsm0 in1_name 1 samphold1_name 1 [];
        add_link_in_scsm0 in2_name 1 samphold2_name 1 [];
        add_link_in_scsm0 samphold1_name 1 relational_op_name 1 [];
        add_link_in_scsm0 samphold2_name 1 relational_op_name 2 [];
        add_link_in_scsm0 relational_op_name 1 convert_name 1 [];
        add_link_in_scsm0 convert_name 1 out_name 1 [];

        add_event_link_in_scsm0 sample_clock_name 1 clock_split_name 1 [];
        add_event_link_in_scsm0 clock_split_name 1 samphold1_name 1 [];
        add_event_link_in_scsm0 clock_split_name 2 samphold2_name 1 [];
      ] in

      [
        sample_clock;
        samphold1;
        samphold2;
        clock_split;
        links;
      ] in

  let super_body =
  (
    in_port1 ::
    in_port2 ::
    out_port ::
    relational_op ::
    convert ::
    inside_super_body
  ) in

  super_block_in_scsm0 block_id super_body
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
