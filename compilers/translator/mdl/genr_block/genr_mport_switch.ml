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
(****************************-*******************************************)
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

(* $Id$ *)

open Mdl_block_types
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type MultiPortSwitch
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let rev_map_i_start start f l =
  let rec loop accu i = function
    | [] -> accu
    | x :: l -> loop (f i x :: accu) (i + 1) l in
  loop [] start l
;;

let rev_map_i_start2 start f l1 l2 =
  let rec loop accu i l1 l2 =
    match l1, l2 with
    | [], [] -> accu
    | x :: l1, y :: l2 -> loop (f i x y :: accu) (i + 1) l1 l2
    | _, _ ->
     failwith "rev_map_i_start2: \
              the two list arguments should have the same length" in
  loop [] start l1 l2
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let get_rule () =
    match get_value "RndMeth" with
    | "Floor" -> 3
    | "Round" -> 1
    | "Zero" -> 0
    | "Ceiling" -> 2
    | s ->
      Genr_utilities.warning (Printf.sprintf
         "Rounding rule %s not supported; Round used instead."
          s);
      1
  and get_base () =
    match get_value_bool genr_info "zeroidx" with
    | true -> 0
    | false -> 1 in

  let rule = Ss (string_of_int (get_rule ()))
  and base = Ss (string_of_int (get_base ()))  in

  let sample_time = Genr_utilities.get_sample_time_value genr_info in
  let nin_string = get_value "Inputs" in
  let nin_int = int_of_string nin_string + 1 in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let scicos_parameters =
      (Si "nin", Ss nin_string), [
       Si "base", base;
       Si "rule", rule;
    ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | Ss _ | Sv _ ->

    let out_data_type = Genr_utilities.get_out_data_type_value genr_info in

    let in_names, in_ports =
      Genr_utilities.in_ports_in_scm0 nin_int in

    let samphold_names, sampholds =
      Genr_utilities.sampholds_in_scsm0 out_data_type nin_int in

    let split_event_name = "split_event"
    and sample_clock_name = "sample_clock" in

    let out_port_name = "out"
    and mport_switch_name = "mport_switch" in

    let split_event =
      Genr_utilities.split_event_in_scsm0 split_event_name (1, nin_int) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, nin_int + 1) in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in

    let mport_switch =
      let nports = (nin_int, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 mport_switch_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "nin", Scicos_value (Ss nin_string);
             Scicos_arg "base", Scicos_value base;
             Scicos_arg "rule", Scicos_value rule;
           ]
           [] blk0 genr_info)
        nports
        (2, 0) in

    let in_links =
      rev_map_i_start2 1
        (fun _i in_port_name samphold_name ->
         add_link_in_scsm0 in_port_name 1 samphold_name 1 [])
        in_names
        samphold_names in

    let samphold_mport_switch_links =
      rev_map_i_start 1
        (fun i samphold_port_name ->
         add_link_in_scsm0 samphold_port_name 1 mport_switch_name i [])
        samphold_names in

    let samphold_split_links =
      rev_map_i_start 1
        (fun i samphold_port_name ->
         add_event_link_in_scsm0 split_event_name i samphold_port_name 1 [])
        samphold_names in

    let links = [
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 split_event_name 1 [];
      add_link_in_scsm0 mport_switch_name 1 out_port_name 1 [];
    ] in

    let in_ports = list_of_clist in_ports in
    let sampholds = list_of_clist sampholds in

    let super_body =
    [
      in_ports;
      sampholds;
      split_event;
      sample_clock;
      out_port;
      mport_switch;
      in_links;
      samphold_mport_switch_links;
      samphold_split_links;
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
