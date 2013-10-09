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
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type DigitalClock
;;
let scicos_block_type = scicos_block_type_for mdl_block_type;;

let genr block_id genr_info =

  let out_data_type = Genr_utilities.get_out_data_type_value genr_info
  and sat = Genr_utilities.get_saturation_value genr_info
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  let out_port_name = "out"
  and time_f_name = "time_f"
  and virtual_clk0_name = "virtual_clk0"
  and sample_clock_name = "sample_clock"
  and convert_name = "convert" in

  let out_port =
    Genr_utilities.out_port_in_scsm0 out_port_name 1 (2, 0) in

  let time_f =
    Genr_utilities.time_f_in_scsm0 time_f_name (0, 0) in

  let virtual_clk0 =
    Genr_utilities.virtual_clk0_in_scsm0 virtual_clk0_name (1, 1) in

  let sample_clock =
    Genr_utilities.sample_clock_in_scsm0
      sample_clock_name sample_time (1, 2) in

  let convert =
    Genr_utilities.convert_in_scsm0
      convert_name out_data_type sat (1, 0) in

  let links = [
    Genr_utilities.add_link_in_scsm0 time_f_name 1 convert_name 1 [];
    Genr_utilities.add_link_in_scsm0 convert_name 1 out_port_name 1 [];
    Genr_utilities.add_event_link_in_scsm0
      sample_clock_name 1 virtual_clk0_name 1 [];
  ] in

  let super_body = [
    out_port;
    time_f;
    virtual_clk0;
    sample_clock;
    convert;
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
