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
  Mdl_basics_explicit_ast.Explicit_block_type ToWorkspace
;;
let scicos_block_type = scicos_block_type_for mdl_block_type;;

let genr block_id genr_info =

  let variable_name =
    Ss (Genr_utilities.get_value_string genr_info "VariableName")
  and max_data_points =
    Sv (Genr_utilities.get_value_string genr_info "MaxDataPoints")
  and sample_time =
    Genr_utilities.get_sample_time_value genr_info in

  let decimation_string =
    Genr_utilities.get_value_string genr_info "Decimation" in
  if decimation_string <> "1" then
    Say.warning
      (Printf.sprintf
         "genr_to_workspace: decimation factor %s not supported, set to 1"
         decimation_string);

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let scicos_parameters =
      (Si "nz", max_data_points), [
      Si "varnam", variable_name;
      Si "herit", Ss "1"; ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]
  | Ss _ | Sv _ ->

    let in_port_name = "in"
    and to_workspace_name = "to_workspace"
    and sample_clock_name = "sample_clock" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
    let to_workspace =
      let nports = (1, 0) in
      Genr_utilities.
      add_block_body_in_scsm0 to_workspace_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "nz", Scicos_value max_data_points;
             Scicos_arg "varnam", Scicos_value variable_name;
             Scicos_arg "herit", Scicos_value (Ss "0");
           ]
           [] blk0 genr_info)
        nports
        (1, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 to_workspace_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 to_workspace_name 1 [];
    ] in

    let super_body = [
      in_port;
      to_workspace;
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
