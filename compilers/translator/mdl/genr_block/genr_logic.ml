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

(* $Id: genr_data_type_conversion.ml 4906 2011-09-16 16:01:33Z weis $ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let simulink_block_type = Explicit_block_type Logic;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for simulink_block_type
;;

let genr block_id desc =

  let out_data_type = Genr_utilities.get_out_data_type desc in
  let sample_time = Genr_utilities.get_sample_time desc in

  match sample_time with
  | "-1" ->
    (* Only supported case *)
    (* This simply is a Scicos LOGICAL_OP block, with
       nin, rule, Datatype, tp.
       From simulink block Logic
        Operator : "enum"
        Inputs : "string"
        IconShape : "enum"
        AllPortsSameDT : "boolean"
        OutDataTypeStr : "string"
        SampleTime : "string"
    *)

    genr_code_for (Explicit_block_type DataTypeConversion)
      [ Scicos_arg "it", Scicos_value "-1";
        Scicos_arg "ot", Scicos_value out_data_type;
        Scicos_arg "np", Scicos_value saturation; ]
      [] block_id desc

    let in_port_name = "in"
    and samphold_name = "samphold"
    and sample_clock_name = "sample_clock"
    and convert_name = "convert"
    and out_port_name = "out_port" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name "1" (0, 0) in

    let samphold =
      Genr_utilities.samphold_in_scsm0 samphold_name out_data_type (1, 0) in

    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0 sample_clock_name sample_time (1, 1) in

    let convert =
      Genr_utilities.convert_in_scsm0 convert_name out_data_type saturation (2, 0) in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (3, 0) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 convert_name 1 [];
      add_link_in_scsm0 convert_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 samphold_name 1 [];
    ] in

    let super_body = [
      in_port;
      samphold;
      sample_clock;
      convert;
      out_port;
      links;
    ] in

    super_block_in_scsm0 block_id super_body

  | sample_time ->
    (* Not inherited logic block not supported *)
    Say.warning
      (Printf.sprintf
         "Logic block: unsupported not inherited logical block");
    (* Generate a fake super block for the not inherited logic block *)
;;

Genr_block.add_translator simulink_block_type genr
;;
