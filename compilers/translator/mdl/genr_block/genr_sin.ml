(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2012 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: genr_sin.ml 5170 2012-01-23 17:52:54Z weis $ *)

open Mdl_block_types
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

let genr block_id desc =

  let get_value = Genr_utilities.get_value_string desc in

  let offset = get_value "Offset"
  and phase = get_value "Phase"
  and frequency = get_value "Frequency"
  and amplitude = get_value "Amplitude"
  and bias = get_value "Bias"
  and samples = get_value "Samples" in

  let sine_type = get_value "SineType"
  and sample_time = Genr_utilities.get_sample_time desc in

  let scicos_parameters =
    (Si "Of", Sv offset), [
    (Si "Ph", Sv phase);
    (Si "Fr", Sv frequency);
    (Si "A", Sv amplitude);
    (Si "B", Sv bias);
    (Si "S", Sv samples);
    ] in

(* From here need to FIXME *)

  match sine_type with
  | "Time based" ->
    ignore scicos_parameters;
    Say.fatal_error
(*    Say.warning*)
      "Sin Simulink block translation: \
       \"Time Based\" type not yet implemented";
    Genr_not_yet_translated.genr block_id desc

  | _ty ->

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

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
