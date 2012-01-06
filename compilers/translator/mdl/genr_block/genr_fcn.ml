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

(* $Id: genr_discrete_pulse_generator.ml 4552 2011-04-07 16:58:16Z weis $ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

(*
        Ports        [1,1]
        BlockInterfaceParameters {
        Expr : "string"
        SampleTime : "string"

        SourceType "EXPRESSION"
        SourceBlock "scsmisclib"
        Ports    [2,1,0,0]
        BlockInterfaceParameters {
        %nin : "string"
        %exx : "string"
        %usenz : "string"
*)
let mdl_block_type = Explicit_block_type Fcn
;;

let scicos_block_type =
  scicos_block_type_for mdl_block_type
;;

let expression_body block_id expr =
  let scicos_parameters =
    (Si "%nin", Sv "1"), [
    (Si "%exx", Sv expr);
    (Si "%usenz", Sv "0");
    ] in
  [
    Instantiate_block (block_id, scicos_block_type);
    Set_block_parameters (block_id, scicos_parameters);
  ]
;;

let genr block_id desc =

  let expr = Genr_utilities.get_value_string desc "Expr"
  and sample_time = Genr_utilities.get_sample_time desc in

  match sample_time with
  | "-1" ->
    list (expression_body block_id expr)
  | _ ->

    let in_port_name = "in"
    and out_port_name = "out"
    and samphold_name = "samphold"
    and expression_name = "expression"
    and sample_clock_name = "sample_clock" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name "1" (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (3, 0) in
    let out_data_type =
      Genr_utilities.scicos_out_data_type
        (Mdl_deep_ast.Deep_string "double") in
    let samphold =
      Genr_utilities.samphold_in_scsm0 samphold_name out_data_type (1, 0) in
    let expression =
      let body = expression_body Genr_utils.blk0 expr in
      Genr_utilities.add_block_body_in_scsm0 expression_name body (2, 0) in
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
