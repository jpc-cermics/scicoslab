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
  Mdl_basics_explicit_ast.Explicit_block_type Sin
;;

let scicos_block_type =
  scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let phase = Sv (get_value "Phase")
  and frequency = Sv (get_value "Frequency")
  and amplitude = Sv (get_value "Amplitude")
  and bias = get_value "Bias" in

  let sine_type = get_value "SineType"
  and time_source = get_value "TimeSource"
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  let time_source_generator block_id =
    let scicos_parameters =
      (Si "M", amplitude), [
       Si "F", frequency;
       Si "P", phase;
      ] in
    [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ] in

  let sample_time_source_generator ty  =
    let out_port_name = "out"
    and sin_name = "sin"
    and virtual_clk0_name = "virtual_clk0"
    and sample_clock_name = "sample_clock" in

    let out_port = Genr_utilities.out_port_in_scsm0 out_port_name 1 (1, 0) in

    let sin =
      let nports = (0, 1) in
      let body = time_source_generator Genr_utils.blk0 in
      Genr_utilities.add_block_body_in_scsm0
        sin_name body nports (0, 0) in

    let virtual_clk0 =
      Genr_utilities.virtual_clk0_in_scsm0 virtual_clk0_name (1, 1) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name ty (1, 2) in

    let links = [
      Genr_utilities.add_link_in_scsm0 sin_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
         sample_clock_name 1 virtual_clk0_name 1 [];
    ] in

    let super_body = [
      out_port;
      sin;
      virtual_clk0;
      sample_clock;
      links;
    ] in
    Genr_utilities.super_block_in_scsm0 block_id super_body  in

  match time_source, sine_type with
  | "Use simulation time", "Time based" ->
    if bias = "0" then
      match sample_time with
      | Ss "0" | Sv "0" -> list (time_source_generator block_id)
      | (Ss _ | Sv _) as ty ->  sample_time_source_generator ty
    else begin
      Say.warning
        "Sin Simulink block translation: \
         non zero bias not yet supported";
      Genr_not_yet_translated.genr block_id genr_info
    end
  | "Use simulation time", "Sample based" ->
    Say.warning
      "Sin Simulink block translation: \
       \"Frame Based\" type not yet implemented";
    Genr_not_yet_translated.genr block_id genr_info
  | "Use external signal", "Time based" ->
    Say.warning
      "Sin Simulink block translation: \
       \"Use external signal\" option not yet implemented";
    Genr_not_yet_translated.genr block_id genr_info
  | "Use external signal", "Sample based" ->
    Say.warning
      "Sin Simulink block translation: \
       \"Frame Based\" type not yet implemented";
    Genr_not_yet_translated.genr block_id genr_info
  | t1, t2 ->
    Say.warning
       (Printf.sprintf
          "Sin Simulink block translation: \
          time source %s or sine type %s not yet implemented" t1 t2);
    Genr_not_yet_translated.genr block_id genr_info
;;

(*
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
        let nports = (1, 0) in
        let block_body = [
          Instantiate_block (Genr_utils.blk0, Sbt "Extract_Activation");
        ] in
        add_block_body_in_scsm0
          extract_activation_name block_body nports (2, 1) in
      let split = split_in_scsm0 split_name (1, 0) in

      let links = [
        Genr_utilities.
        add_link_in_scsm0 in_name 1 split_name 1 [];
        add_link_in_scsm0 split_name 1 samphold_name 1 [];
        add_link_in_scsm0 split_name 2 extract_activation_name 1 [];
        add_link_in_scsm0 samphold_name 1 out_name 1 [];
        add_event_link_in_scsm0 samphold_name 1 extract_activation_name 1 [];
      ] in

      [
        split;
        extract_activation;
        links;
      ]

    | _ ->

      let sample_clock_name = "sample_clock" in

      let sample_clock =
        Genr_utilities.sample_clock_in_scsm0
          sample_clock_name sample_time (2, 1) in

      let links = [
        Genr_utilities.
        add_link_in_scsm0 in_name 1 samphold_name 1 [];
        add_link_in_scsm0 samphold_name 1 out_name 1 [];
        add_event_link_in_scsm0 sample_clock_name 1 samphold_name 1 [];
      ] in

      [
        sample_clock;
        links;
      ] in

  let super_body =
  (
    in_port ::
    out_port ::
    samphold ::
    inside_super_body
  ) in

  super_block_in_scsm0 block_id super_body
;;
*)

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
