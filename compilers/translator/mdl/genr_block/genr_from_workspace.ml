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

(* $Id: genr_from_workspace.ml 4552 2011-04-07 16:58:16Z weis $ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type = Explicit_block_type FromWorkspace;;
let scicos_block_type = scicos_block_type_for mdl_block_type;;

let method_of_output_after_value m =
  match m with
  | Ss m | Sv m ->
    let m =
      match m with
      | "Setting to zero" -> 0
      | "Holding final value" -> 1
      | "Cyclic repetition" -> 2
      | "Extrapolation" -> 3
      | s ->
        Say.warning (
         Printf.sprintf
           "genr_from_workspace: output method %s is not supported,\
            holding final value"
           s);
        1 in
    Ss (string_of_int m)
;;

let genr block_id genr_info =

  let variable_name =
    Instructions.Ss
      (Genr_utilities.get_value_string genr_info "VariableName")
  and sample_time = Genr_utilities.get_sample_time_value genr_info
  and interpolate =
    Genr_utilities.scicos_out_bool_value
      (Genr_utilities.get_value_bool genr_info "Interpolate")
  and zcr = Genr_utilities.get_zero_crossing_value genr_info
  and output_after_final_value =
    Instructions.Sv
      (Genr_utilities.get_value_string genr_info "OutputAfterFinalValue") in

  match sample_time with
  | Ss "0" | Sv "0" ->
    let scicos_parameters =
      (Si "varnam", variable_name), [
       Si "Method", interpolate;
       Si "ZC", zcr;
       Si "OutEnd", method_of_output_after_value output_after_final_value;
    ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]
  | Ss _ | Sv _ ->
    let out_port_name = "out"
    and from_workspace_name = "from_workspace"
    and sample_clock_name = "sample_clock" in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (1, 0) in
    let from_workspace =
      let nports = (0, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 from_workspace_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "varnam", Scicos_value variable_name;
             Scicos_arg "Method", Scicos_value interpolate;
             Scicos_arg "ZC", Scicos_value zcr;
             Scicos_arg "OutEnd",
               Scicos_value (
                 method_of_output_after_value output_after_final_value);
           ]
           [] blk0 genr_info)
        nports
        (0, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (0, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0
        from_workspace_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 from_workspace_name 1 [];
    ] in

    let super_body = [
      out_port;
      from_workspace;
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
