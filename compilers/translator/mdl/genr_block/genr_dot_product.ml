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
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type DotProduct
;;
let scicos_block_type = scicos_block_type_for mdl_block_type;;

let mdl_block_type2 =
  Mdl_basics_explicit_ast.Explicit_block_source_type "Dot Product"
;;

let genr block_id genr_info =

  (* let SaturateOnIntegerOverflow =
    // NOT SUPPORTED BECAUSE MATTRAN DOES NOT SUPPORT INTEGERS *)

  let out_data_type = Genr_utilities.get_out_data_type_value genr_info
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  let get_dtype () =
     (* MATTRAN only supports real and complex *)
     match out_data_type with
     | Ss ("1" | "2" | "-1") -> out_data_type
     | Sv ("1" | "2" | "-1" as ty) -> Ss ty
     | Ss s | Sv s ->
        Say.warning
          (Printf.sprintf
             "Dot Product Simulink block translation: \
              double is used in place of Data type %s" s);
        Ss "1" in

  let in_port1_name = "in1"
  and in_port2_name = "in2"
  and out_port_name = "out"
  and mat_mul_name = "mat_mul"
  and transpose_name = "tranpose"  in

  let in_port1 =
    Genr_utilities.in_port_in_scsm0 in_port1_name 1 (0, 1) in
  let in_port2 =
    Genr_utilities.in_port_in_scsm0 in_port2_name 2 (0, 0) in
  let out_port =
    Genr_utilities.out_port_in_scsm0 out_port_name 1 (4, 0) in
  let mat_mul =
    let nports = (2, 1) in
    Genr_utilities.
    add_block_body_in_scsm0 mat_mul_name
      (genr_instructions_for mdl_block_type
         [
           Scicos_arg "dtype", Scicos_value (get_dtype ());
           Scicos_arg "rule", Scicos_value (Ss "1");
           Scicos_arg "np", Scicos_value (Ss "2");
         ]
         [] blk0 genr_info)
      nports
      (3, 0) in
  let transpose =
    let nports = (1, 1) in
    Genr_utilities.
    add_block_body_in_scsm0 transpose_name
      (genr_instructions_for_scicos_block_type (Sbt "MATTRAN")
         [
           Scicos_arg "type", Scicos_value (get_dtype ());
           Scicos_arg "rule", Scicos_value (Ss "1");
         ]
         [] blk0 genr_info)
      nports
      (2, 1) in

  let super_body =
    match sample_time with
    | Ss "-1" | Sv "-1" ->
      let links = [
        Genr_utilities.add_link_in_scsm0 in_port1_name 1 transpose_name 1 [];
        add_link_in_scsm0 in_port2_name 1 mat_mul_name 2 [];
        add_link_in_scsm0 transpose_name 1 mat_mul_name 1 [];
        add_link_in_scsm0 mat_mul_name 1 out_port_name 1 [];
      ] in

      [
        in_port1;
        in_port2;
        out_port;
        transpose;
        mat_mul;
        links;
      ]

    | Ss _ | Sv _ ->

      let samphold1_name = "samphold1"
      and samphold2_name = "samphold2"
      and split_event_name = "split_event"
      and sample_clock_name = "sample_clock" in
      let split_event =
        Genr_utilities.split_event_in_scsm0 split_event_name (1, 2) in
      let samphold1 =
        Genr_utilities.samphold_in_scsm0 samphold1_name out_data_type (1, 0) in
      let samphold2 =
        Genr_utilities.samphold_in_scsm0 samphold2_name out_data_type (1, 1) in
      let sample_clock =
        Genr_utilities.sample_clock_in_scsm0
          sample_clock_name sample_time (1, 3) in

      let links = [
        Genr_utilities.add_link_in_scsm0 in_port1_name 1 samphold1_name 1 [];
        Genr_utilities.add_link_in_scsm0 in_port2_name 1 samphold2_name 1 [];
        add_link_in_scsm0 samphold1_name 1 transpose_name 1 [];
        add_link_in_scsm0 transpose_name 1 mat_mul_name 1 [];
        add_link_in_scsm0 samphold2_name 1 mat_mul_name 2 [];
        add_link_in_scsm0 mat_mul_name 1 out_port_name 1 [];
        Genr_utilities.add_event_link_in_scsm0
          sample_clock_name 1 split_event_name 1 [];
        Genr_utilities.add_event_link_in_scsm0
          split_event_name 1 samphold1_name 1 [];
        Genr_utilities.add_event_link_in_scsm0
          split_event_name 2 samphold2_name 1 [];
      ] in

      [
        in_port1;
        in_port2;
        out_port;
        split_event;
        samphold1;
        samphold2;
        mat_mul;
        transpose;
        sample_clock;
        links;
      ] in

  super_block_in_scsm0 block_id super_body
;;

add_translator mdl_block_type genr
;;

add_translator mdl_block_type2 genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
