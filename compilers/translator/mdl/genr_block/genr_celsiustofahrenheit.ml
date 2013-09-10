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

open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
Mdl_basics_explicit_ast.Explicit_block_source_type "CelsiusToFahrenheit"
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let nin = Ss "1"
  and exx = Ss "u1 * 9 / 5 + 32"
  and zcr = Ss "0"
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let scicos_parameters =
      (Si "%nin", nin), [
       Si "%exx", exx;
       Si "%usenz", zcr;
    ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | Ss _ | Sv _ ->

    let in_port_name = "in"
    and out_port_name = "out"
    and samphold_name = "samphold"
    and celsiustofahrenheit_name = "celsiustofahrenheit"
    and sample_clock_name = "sample_clock"
    and out_data_type = Ss "-1" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in
    let samphold =
      Genr_utilities.samphold_in_scsm0 samphold_name out_data_type (1, 0) in
    let celsiustofahrenheit =
      let nports = (1, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 celsiustofahrenheit_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "%nin", Scicos_value nin;
             Scicos_arg "%exx", Scicos_value exx;
             Scicos_arg "%usenz", Scicos_value zcr;
           ]
           [] blk0 genr_info)
        nports
        (2, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 celsiustofahrenheit_name 1 [];
      add_link_in_scsm0 celsiustofahrenheit_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 samphold_name 1 [];
    ] in

    let super_body = [
      in_port;
      out_port;
      samphold;
      celsiustofahrenheit;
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
