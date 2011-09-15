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

  let sample_time = Genr_utilities.get_sample_time desc in

  let in_name = "in"
  and out_name = "out"
  and samphold_name = "samphold" in

  let in_port = Genr_utilities.in_port_in_scsm0 in_name "1" (0, 0) in
  let out_port = Genr_utilities.out_port_in_scsm0 out_name "1" (3, 0) in

  let samphold =
    Genr_utilities.samphold_in_scsm0 samphold_name "-1" (2, 0) in

  let inside_super_body =
    match sample_time with
    | "-1" ->

      let extract_activation_name = "extract_activation"
      and split_name = "split" in

      let extract_activation =
        let block_body =
          [
            Instantiate_block (blk0, Sbt "Extract_Activation");
          ] in
        add_block_body_in_scsm0 extract_activation_name block_body (2, 1) in
      let split =
        let block_body =
          [
            Instantiate_block (blk0, Sbt "SPLIT_f");
          ] in
        add_block_body_in_scsm0 split_name block_body (1, 0) in

      let links = [
        Genr_utilities.
        add_link_in_scsm0 in_name 1 split_name 1 [];
        add_link_in_scsm0 split_name 1 samphold_name 1 [];
        add_link_in_scsm0 split_name 2 extract_activation_name 1 [];
        add_link_in_scsm0 samphold_name 1 out_name 1 [];
        add_event_link_in_scsm0 samphold_name 1 extract_activation_name 1 [];
      ] in

      [
        (* 1, 0 *)
        split;
        (* 2, 1 *)
        extract_activation;
        links;
      ]

    | _ ->

      let sample_clock_name = "sample_clock" in

      let sample_clock =
        Genr_utilities.sample_clock_in_scsm0 sample_clock_name sample_time (2, 1) in

      let links = [
        Genr_utilities.
        add_link_in_scsm0 in_name 1 samphold_name 1 [];
        add_link_in_scsm0 samphold_name 1 out_name 1 [];
        add_event_link_in_scsm0 sample_clock_name 1 samphold_name 1 [];
      ] in

      [
        (* 2, 1 *)
        sample_clock;
        links;
      ] in

  let super_body =
  (
    (* 0, 0 *)
    in_port ::
    (* 3, 0 *)
    out_port ::
    (* 2, 0 *)
    samphold ::
    inside_super_body
  ) in

  super_block_in_scsm0 id super_body
;;

add_translator (Explicit_block_type ZeroOrderHold) genr
;;
