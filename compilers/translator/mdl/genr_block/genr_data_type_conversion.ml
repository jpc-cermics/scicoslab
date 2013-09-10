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
open Mdl_basics_explicit_ast
open Instructions
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type DataTypeConversion
;;
let scicos_block_type = scicos_block_type_for mdl_block_type;;

let genr block_id genr_info =

   (* OutMin= para.OutMin  // not supported
   OutMax= para.OutMax // not supported *)
  let out_data_type = get_out_data_type_value genr_info in

  (* LockScale= para.LockScale // not supported
   ConvertRealWorld= para.ConvertRealWorld // not supported
   RndMeth= para.RndMeth // not supported *)
  let saturation = get_saturation_value genr_info in
  let sample_time = get_sample_time_value genr_info in

  match sample_time with
  | Instructions.Ss "-1" | Instructions.Sv "-1" ->
    genr_code_for (Explicit_block_type DataTypeConversion)
      [ Scicos_arg "it", Scicos_value (Ss "-1");
        Scicos_arg "ot", Scicos_value out_data_type;
        Scicos_arg "np", Scicos_value saturation; ]
      [] block_id genr_info

  | Ss _ | Sv _ ->

    let in_port_name = "in"
    and samphold_name = "samphold"
    and sample_clock_name = "sample_clock"
    and convert_name = "convert"
    and out_port_name = "out_port" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in

    let samphold =
      Genr_utilities.samphold_in_scsm0
        samphold_name out_data_type (1, 0) in

    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let convert =
      Genr_utilities.convert_in_scsm0
        convert_name out_data_type saturation (2, 0) in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in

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
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
