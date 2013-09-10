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
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type Backlash
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let zcr = Genr_utilities.get_zero_crossing_value genr_info
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  let get_value = Genr_utilities.get_value_string genr_info in
  let backlash_width = Sv (get_value "BacklashWidth")
  and initial_output = Sv (get_value "InitialOutput") in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let scicos_parameters =
      (Si "ini", initial_output), [
       Si "gap", backlash_width;
       Si "zcr", zcr;
    ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | Ss _ | Sv _ ->

    let in_port_name = "in"
    and out_port_name = "out"
    and samphold_name = "samphold"
    and backlash_name = "backlash"
    and sample_clock_name = "sample_clock" in

    let inherit_data_type = Ss "-1" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in
    let samphold =
      Genr_utilities.samphold_in_scsm0
        samphold_name inherit_data_type (1, 0) in
    let backlash =
      let nports = (1, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 backlash_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "ini", Scicos_value initial_output;
             Scicos_arg "gap", Scicos_value backlash_width;
             Scicos_arg "zcr", Scicos_value zcr;
           ]
           [] blk0 genr_info)
        nports
        (2, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 backlash_name 1 [];
      add_link_in_scsm0 backlash_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 samphold_name 1 [];
    ] in

    let super_body = [
      in_port;
      out_port;
      samphold;
      backlash;
      sample_clock;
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
