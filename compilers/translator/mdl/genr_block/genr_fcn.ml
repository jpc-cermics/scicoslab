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
open Concat_list
open Instructions
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Explicit_block_type Fcn
;;

let scicos_block_type =
  scicos_block_type_for mdl_block_type
;;

let expression_body block_id expr =
  let exx = Mbd_to_target.translate_string expr in
  let scicos_parameters =
    (Si "%nin", Ss "1"), [
    (Si "%exx", Ss exx);
    (Si "%usenz", Ss "0");
    ] in
  [
    Instantiate_block (block_id, scicos_block_type);
    Set_block_parameters (block_id, scicos_parameters);
  ]
;;

let genr block_id genr_info =

  let expr = Genr_utilities.get_value_string genr_info "Expr"
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    list (expression_body block_id expr)
  | Ss _ | Sv _ ->

    let in_port_name = "in"
    and out_port_name = "out"
    and samphold_name = "samphold"
    and expression_name = "expression"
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
    let expression =
      let nports = (1, 1) in
      let body = expression_body Genr_utils.blk0 expr in
      Genr_utilities.add_block_body_in_scsm0
        expression_name body nports (2, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 expression_name 1 [];
      add_link_in_scsm0 expression_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 samphold_name 1 [];
    ] in

    let super_body = [
      in_port;
      out_port;
      samphold;
      expression;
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
