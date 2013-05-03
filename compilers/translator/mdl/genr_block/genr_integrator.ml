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

(* $Id: genr_discrete_pulse_generator.ml 5010 2011-10-20 18:21:51Z weis $ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type = Explicit_block_type Integrator;;

let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id desc =

(* let saturation = get_value_bool desc "LimitOutput" in

  let maxp = get_value_int desc "UpperSaturationLimit"
  and lowp = get_value_int desc "LowerSaturationLimit"
  and x0 = get_value_string desc "InitialCondition" in *)
  let external_reset = get_value_string desc "ExternalReset"
  and initial_condition_source =
    get_value_string desc "InitialConditionSource" in

  match external_reset, initial_condition_source with
  | "none", "internal" ->
    Genr_utilities.genr_code_for mdl_block_type
      [ Scicos_arg "x0", Simulink_arg "InitialCondition";
        Scicos_arg "reinit", Scicos_value "0";
        Scicos_arg "satur", Simulink_arg_bool "LimitOutput";
        Scicos_arg "maxp", Simulink_arg "UpperSaturationLimit";
        Scicos_arg "lowp", Simulink_arg "LowerSaturationLimit"; ]
      [] block_id desc

  | "none", "external" ->
    let in_port1_name = "in1"
    and in_port2_name = "in2"
    and out_port_name = "out"
    and integrator_name = "integrator"
    and event_gen_name = "event_gen" in

    let in_port1 =
      Genr_utilities.in_port_in_scsm0 in_port1_name "1" (0, 1) in
    let in_port2 =
      Genr_utilities.in_port_in_scsm0 in_port2_name "2" (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (3, 0) in
    let integrator =
      let nports = (2, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 integrator_name
        (genr_instructions_for mdl_block_type
           [
            Scicos_arg "x0", Simulink_arg "InitialCondition";
            Scicos_arg "reinit", Scicos_value "1";
            Scicos_arg "satur", Simulink_arg_bool "LimitOutput";
            Scicos_arg "maxp", Simulink_arg "UpperSaturationLimit";
            Scicos_arg "lowp", Simulink_arg "LowerSaturationLimit";
           ]
           [] blk0 desc)
        nports
        (1, 0) in

    let event_gen =
      let nports = (0, 0) in
      Genr_utilities.
      add_block_body_in_scsm0 event_gen_name
        (genr_instructions_for_scicos_block_type (Sbt "EVTGEN_f")
           [
            Scicos_arg "tt", Scicos_value "0";
           ]

           [] blk0 desc)
        nports
        (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port1_name 1 integrator_name 1 [];
      add_link_in_scsm0 in_port2_name 1 integrator_name 2 [];
      add_link_in_scsm0 integrator_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        event_gen_name 1 integrator_name 1 [];
    ] in

    let super_body = [
      in_port1;
      in_port2;
      out_port;
      integrator;
      event_gen;
      links;
    ] in

    super_block_in_scsm0 block_id super_body
  | ("rising" | "falling" | "either" | "level" | "level hold" as s), _ ->
    Say.warning
      (Printf.sprintf
         "Integrator Simulink block translation: \
          %S configuration is not yet implemented" s);
    Genr_not_yet_translated.genr block_id desc
  | s, _ ->
    Say.warning
      (Printf.sprintf
         "Integrator Simulink block translation: \
          unknown configuration %S" s);
    Genr_not_yet_translated.genr block_id desc
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
