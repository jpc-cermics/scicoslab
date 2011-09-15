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

(* $Id: genr_compare_to_constant.ml 4384 2011-03-20 23:40:06Z weis $ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let genr id desc =

  let op = Genr_utilities.get_relop desc "Operator"
(*  and input_same_data_type = get_value desc "InputSameDT" *)
  and zcr = Genr_utilities.get_zero_crossing desc
  and out_data_type = Genr_utilities.get_out_data_type desc
  and sample_time = Genr_utilities.get_sample_time desc in

  let in1_name = "in1"
  and in2_name = "in2"
  and out_name = "out"
  and relational_op_name = "relational_op"
  and convert_name = "convert" in

  let in_port1 = Genr_utilities.in_port_in_scsm0 in1_name "1" (0, 1) in
  let in_port2 = Genr_utilities.in_port_in_scsm0 in2_name "2" (0, 0) in
  let out_port = Genr_utilities.out_port_in_scsm0 out_name "1" (4, 1) in

  let relational_op =
    Genr_utilities.relational_op_in_scsm0 relational_op_name op zcr out_data_type (2, 1) in

  let convert =
    let saturation = "0" in
    Genr_utilities.convert_in_scsm0 convert_name out_data_type saturation (3, 1) in

  let inside_super_body =
    match sample_time with
    | "-1" ->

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

    | _ ->

      let sample_clock_name = "sample_clock"
      and samphold1_name = "samphold1"
      and samphold2_name = "samphold2"
      and clock_split_name = "clock_split" in

      let sample_clock = sample_clock_in_scsm0 sample_clock_name sample_time (2, 3) in
      let samphold1 = samphold_in_scsm0 samphold1_name out_data_type (1, 1) in
      let samphold2 = samphold_in_scsm0 samphold2_name out_data_type (1, 0) in
      let clock_split =
        let block_body =
          [
            Instantiate_block (blk0, Sbt "CLKSPLIT_f");
          ] in
        add_block_body_in_scsm0 clock_split_name block_body (2, 2) in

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
        (* 2, 3 *)
        sample_clock;
        (* 1, 1 *)
        samphold1;
        (* 1, 0 *)
        samphold2;
        (* 2, 2 *)
        clock_split;
        links;
      ] in

  let super_body =
  (
    (* 0, 1 *)
    in_port1 ::
    (* 0, 0 *)
    in_port2 ::
    (* 4, 1 *)
    out_port ::
    (* 2, 1 *)
    relational_op ::
    (* 3, 1 *)
    convert ::
    inside_super_body
  ) in

  super_block_in_scsm0 id super_body
;;

add_translator (Explicit_block_type RelationalOperator) genr
;;
