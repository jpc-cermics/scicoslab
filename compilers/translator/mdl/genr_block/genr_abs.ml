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

(* $Id$ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let simulink_block_type =
   Mdl_basics_explicit_ast.Explicit_block_type Abs
;;

let genr block_id desc =

  let zcr = Genr_utilities.get_zero_crossing desc
  and out_data_type = Genr_utilities.get_out_data_type desc
  and sample_time = Genr_utilities.get_sample_time desc in

  match sample_time with
  | "-1" -> list (Genr_utilities.absi_body block_id zcr)
  | _ ->

    let in_port_name = "in"
    and out_port_name = "out"
    and samphold_name = "samphold"
    and absi_name = "absi"
    and sample_clock_name = "sample_clock" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name "1" (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (3, 0) in
    let samphold =
      Genr_utilities.samphold_in_scsm0 samphold_name out_data_type (1, 0) in
    let absi =
      Genr_utilities.absi_in_scsm0 absi_name zcr (2, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 absi_name 1 [];
      add_link_in_scsm0 absi_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 absi_name 1 [];
    ] in

    let super_body = [
      in_port;
      out_port;
      samphold;
      absi;
      sample_clock;
      links;
    ] in

  super_block_in_scsm0 block_id super_body
;;

add_translator simulink_block_type genr
;;
