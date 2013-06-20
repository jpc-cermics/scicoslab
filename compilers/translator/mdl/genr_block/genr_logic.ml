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
;;

(** Simulink block [Logic] *)

let mdl_block_type = Explicit_block_type Logic;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let get_scicos_logical_operator op =
  match op with
  | "AND" -> 0
  | "OR" -> 1
  | "NAND" -> 2
  | "NOR" -> 3
  | "XOR" -> 4
  | "NOT" -> 5
  | "NXOR" -> 6
  | s ->
    Genr_utilities.fatal_error
      (Printf.sprintf "Logic block: unsupported logical operator %S" s)
;;

let genr block_id desc =

  let out_data_type = Genr_utilities.get_out_data_type desc in
  let sample_time = Genr_utilities.get_sample_time desc in

  let operator =
    get_scicos_logical_operator
      (Genr_utilities.get_value_string desc "Operator") in

  let nin = Genr_utilities.get_value_string desc "Inputs" in

  match sample_time with
  | "-1" ->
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
    let scicos_parameters =
      (Si "nin", Sv nin), [
       Si "rule", Ss (string_of_int operator);
       Si "Datatype", Sv out_data_type;
       Si "tp", Ss "0";
    ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | _ ->

    let in_port_name = "in_port"
    and out_port_name = "out_port"
    and samphold_name = "samphold"
    and logic_name = "logic"
    and sample_clock_name = "sample_clock" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name "1" (0, 0) in
    let samphold =
      Genr_utilities.samphold_in_scsm0 samphold_name out_data_type (1, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in
    let logic =
      let nports = (1, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 logic_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "nin", Scicos_value nin;
             Scicos_arg "rule", Scicos_value (string_of_int operator);
             Scicos_arg "Datatype", Scicos_value out_data_type;
             Scicos_arg "tp", Scicos_value "0";
           ]
           [] blk0 desc)
        nports
        (2, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (3, 0) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 logic_name 1 [];
      add_link_in_scsm0 logic_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 samphold_name 1 [];
    ] in

    let super_body = [
      in_port;
      samphold;
      sample_clock;
      logic;
      out_port;
      links;
    ] in

  super_block_in_scsm0 block_id super_body
;;

Genr_block.add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
