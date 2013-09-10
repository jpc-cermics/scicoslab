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
  Mdl_basics_explicit_ast.Explicit_block_type Math
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let sample_time = Genr_utilities.get_sample_time_value genr_info in
  let get_value = Genr_utilities.get_value_string genr_info in
  let operator = get_value "Operator" in

  let euler_number = Sv "exp(1)" in
  let _10_ =  Ss "10" in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    begin match operator with
    | "exp"  ->
      let scicos_parameters = (Si "a", euler_number), [] in
      list [
        Instantiate_block (block_id, scicos_block_type);
        Set_block_parameters (block_id, scicos_parameters);
      ]
    | "10^u"  ->
      let scicos_parameters = (Si "a", _10_), [] in
      list [
        Instantiate_block (block_id, scicos_block_type);
        Set_block_parameters (block_id, scicos_parameters);
      ]
    | "log"  ->
      let scicos_parameters = (Si "a", euler_number), [] in
      list [
        Instantiate_block (block_id, Sbt "LOGBLK_m");
        Set_block_parameters (block_id, scicos_parameters);
      ]
    | "log10"  ->
      let scicos_parameters = (Si "a", _10_), [] in
      list [
        Instantiate_block (block_id, Sbt "LOGBLK_m");
        Set_block_parameters (block_id, scicos_parameters);
      ]
    | "reciprocal" ->
      list [
        Instantiate_block (block_id, Sbt "INVBLK");
      ]
    | "square" ->
      let scicos_parameters = (Si "a", Ss "2"), [] in
      list [
        Instantiate_block (block_id, Sbt "POWBLK_f");
        Set_block_parameters (block_id, scicos_parameters);
      ]
    | t  ->
      Say.warning
        (Printf.sprintf
           "Math Simulink block translation: \
            Operator %s not yet implemented" t);
      Genr_not_yet_translated.genr block_id genr_info
    end
  | Ss _ | Sv _ when not (
    operator = "exp" || operator = "10^u" || operator = "log" ||
    operator="log10" || operator="reciprocal" || operator = "square"
    ) ->
    Say.warning
      (Printf.sprintf
          "Math Simulink block translation: \
           Operator %s not yet implemented" operator);
    Genr_not_yet_translated.genr block_id genr_info
  | Ss _ | Sv _ ->
    let in_port_name = "in"
    and out_port_name = "out"
    and samphold_name = "samphold"
    and math_name = "math"
    and sample_clock_name = "sample_clock" in

    let inherit_data_type = Ss "-1" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in
    let samphold =
      Genr_utilities.samphold_in_scsm0
        samphold_name inherit_data_type (1, 0) in
    let math =
      match operator with
      | "exp"  ->
         let nports = (1, 1) in
         Genr_utilities.
         add_block_body_in_scsm0 math_name
           (genr_instructions_for mdl_block_type
              [
                Scicos_arg "a", Scicos_value (euler_number);
              ]
              [] blk0 genr_info)
           nports
           (2, 0)
      | "10^u"  ->
         let nports = (1, 1) in
         Genr_utilities.
         add_block_body_in_scsm0 math_name
           (genr_instructions_for mdl_block_type
              [
                Scicos_arg "a", Scicos_value (_10_);
              ]
              [] blk0 genr_info)
           nports
           (2, 0)
      | "log"  ->
         let nports = (1, 1) in
         Genr_utilities.
         add_block_body_in_scsm0 math_name
            (genr_instructions_for_scicos_block_type (Sbt "LOGBLK_m")
              [
                Scicos_arg "a", Scicos_value (euler_number);
              ]
              [] blk0 genr_info)
           nports
           (2, 0)
      | "log10"  ->
         let nports = (1, 1) in
         Genr_utilities.
         add_block_body_in_scsm0 math_name
            (genr_instructions_for_scicos_block_type (Sbt "LOGBLK_m")
              [
                Scicos_arg "a", Scicos_value (_10_);
              ]
              [] blk0 genr_info)
           nports
           (2, 0)
      | "reciprocal"  ->
         let nports = (1, 1) in
         Genr_utilities.
         add_block_body_in_scsm0 math_name
            (genr_instructions_for_scicos_block_type (Sbt "INVBLK")
              [
              ]
              [] blk0 genr_info)
           nports
           (2, 0)
      | "square"  ->
         let nports = (1, 1) in
         Genr_utilities.
         add_block_body_in_scsm0 math_name
            (genr_instructions_for_scicos_block_type (Sbt "POWBLK_f")
              [
                 Scicos_arg "a", Scicos_value (Ss "2");
              ]
              [] blk0 genr_info)
           nports
           (2, 0)
      | _ -> assert false in

    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
      add_link_in_scsm0 samphold_name 1 math_name 1 [];
      add_link_in_scsm0 math_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 samphold_name 1 [];
    ] in

    let super_body = [
      in_port;
      out_port;
      samphold;
      math;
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
