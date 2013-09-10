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
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type Lookup
;;
let scicos_block_type = scicos_block_type_for mdl_block_type;;

let rec get_method_extrapo = function
  | "Interpolation-Extrapolation" -> (1, 1)
  | "Interpolation-Use End Values" -> (1, 0)
  | "Use Input Above" -> (8, 0)
  | "Use Input Below" -> (0, 0)
  | "Use Input Nearest" -> (9, 0)
  | s ->
    Say.warning (
      Printf.sprintf "genr_lookup: extrapolation method %s is not\
         supported, using Interpolation-Extrapolation" s);
    get_method_extrapo "Interpolation-Extrapolation"
;;

let genr block_id genr_info =

  let table_name = "Table"
  and output_values_name = "OutputValues" in

  let input_values =
    Instructions.Sv (Genr_utilities.get_value_string genr_info "InputValues")
  and out_data_type =
    Genr_utilities.get_out_data_type_value genr_info
  and table =
    if Genr_utilities.exists_argument genr_info table_name then
      Sv (Genr_utilities.get_value_string genr_info table_name)
    else
      Sv (Genr_utilities.get_parameter_value_string
            genr_info output_values_name)
  and lookup_meth = Genr_utilities.get_value_string genr_info "LookUpMeth"
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  let sci_method, sci_extrapo =
    let m, e = get_method_extrapo lookup_meth in
    Ss (string_of_int m), Ss (string_of_int e) in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let scicos_parameters =
      (Si "Method", sci_method), [
      Si "xx", input_values;
      Si "yy", table;
      Si "extrapo", sci_extrapo;
      Si "graf", Ss "n";
    ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | Ss _ | Sv _ ->

    let in_port_name = "in_port"
    and out_port_name = "out_port"
    and samphold_name = "samphold"
    and lookup_name = "lookup"
    and sample_clock_name = "sample_clock" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in
    let samphold =
      Genr_utilities.samphold_in_scsm0 samphold_name out_data_type (1, 0) in
    let lookup =
      let nports = (1, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 lookup_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "Method", Scicos_value sci_method;
             Scicos_arg "xx", Scicos_value input_values;
             Scicos_arg "yy", Scicos_value table;
             Scicos_arg "extrapo", Scicos_value sci_extrapo;
             Scicos_arg "graf", Scicos_value (Ss "n");
           ]
           [] blk0 genr_info)
        nports
        (2, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 lookup_name 1 [];
      add_link_in_scsm0 lookup_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 lookup_name 1 [];
    ] in

    let super_body = [
      in_port;
      out_port;
      samphold;
      lookup;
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
