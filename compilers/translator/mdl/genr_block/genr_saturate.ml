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
open Instructions
open Concat_list
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type Saturate
;;

let scicos_block_type = scicos_block_type_for mdl_block_type;;

let saturation_body block_id out_min out_max zcr =
  let scicos_parameters =
    (Si "maxp", out_max), [
    (Si "minp", out_min);
    (Si "zeroc", zcr);
    ] in
  [
    Instantiate_block (block_id, scicos_block_type);
    Set_block_parameters (block_id, scicos_parameters);
  ]
;;

let genr block_id genr_info =

  let sample_time = Genr_utilities.get_sample_time_value genr_info
  and zcr = Genr_utilities.get_zero_crossing_value genr_info
  and out_min =
    Sv (Genr_utilities.get_value_string genr_info "LowerLimit")
  and out_max =
    Sv (Genr_utilities.get_value_string genr_info "UpperLimit") in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    list (saturation_body block_id out_min out_max zcr)
  | Ss _ | Sv _ ->

   let in_port_name = "in"
   and out_port_name = "out"
   and samphold_name = "samphold"
   and saturation_name = "saturation"
   and sample_clock_name = "sample_clock" in

   let in_port =
     Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
   let out_port =
     Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in
   let out_data_type =
     Genr_utilities.scicos_out_data_type_value
       (Mdl_deep_ast.Deep_string "double") in
   let samphold =
     Genr_utilities.samphold_in_scsm0 samphold_name out_data_type (1, 0) in
   let saturation =
     let nports = (1, 1) in
     let body = saturation_body Genr_utils.blk0 out_min out_max zcr in
     Genr_utilities.add_block_body_in_scsm0
       saturation_name body nports (2, 0) in
   let sample_clock =
     Genr_utilities.sample_clock_in_scsm0
       sample_clock_name sample_time (1, 1) in

   let links = [
     Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
     add_link_in_scsm0 samphold_name 1 saturation_name 1 [];
     add_link_in_scsm0 saturation_name 1 out_port_name 1 [];
     Genr_utilities.add_event_link_in_scsm0
       sample_clock_name 1 samphold_name 1 [];
   ] in

   let super_body = [
     in_port;
     out_port;
     samphold;
     saturation;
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
