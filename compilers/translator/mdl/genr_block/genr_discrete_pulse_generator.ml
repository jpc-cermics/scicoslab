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
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type DiscretePulseGenerator
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let pulse_type = get_value "PulseType" in
  let time_source = get_value "TimeSource" in
  let amplitude = get_value "Amplitude" in
  let period = get_value "Period" in
  let pulse_width = get_value "PulseWidth" in
  let phase_delay = get_value "PhaseDelay" in
  let sample_time = get_sample_time_value genr_info in

  let non_time_based_generator () =
    Say.warning "DiscretePulseGenerator: \
      non time based pulse type is not supported";
    Genr_not_yet_translated.genr block_id genr_info in

  let time_source_generator block_id =
    let scicos_parameters =
      (Si "E", Sv phase_delay), [
      (Si "W", Sv pulse_width);
      (Si "F", Sv period);
      (Si "A", Sv amplitude);
      ] in
    [
       Instantiate_block (block_id, scicos_block_type);
       Set_block_parameters (block_id, scicos_parameters);
    ] in

  let zero_time_source_generator () =
    list (time_source_generator block_id) in

  let time_based_generator () =
    let out_port_name = "out"
    and pulse_sd_name = "pulse_sd"
    and virtual_clk0_name = "virtual_clk0"
    and sample_clock_name = "sample_clock" in

    let out_port = Genr_utilities.out_port_in_scsm0 out_port_name 1 (1, 0) in

    let pulse_sd =
      let nports = (0, 1) in
      let body = time_source_generator Genr_utils.blk0 in
      Genr_utilities.add_block_body_in_scsm0
        pulse_sd_name body nports (0, 0) in

    let virtual_clk0 =
      Genr_utilities.virtual_clk0_in_scsm0 virtual_clk0_name (1, 1) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 2) in

    let links = [
      Genr_utilities.add_link_in_scsm0 pulse_sd_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 virtual_clk0_name 1 [];
    ] in

    let super_body = [
      out_port;
      pulse_sd;
      virtual_clk0;
      sample_clock;
      links;
    ] in

    Genr_utilities.super_block_in_scsm0 block_id super_body in

  let code =
    match pulse_type, time_source with
    | "Time based", _ -> time_based_generator ()
    | _, "0" -> zero_time_source_generator ()
    | _, _ -> non_time_based_generator () in

  code
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
