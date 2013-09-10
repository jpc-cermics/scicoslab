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
  Mdl_basics_explicit_ast.Explicit_block_type MinMax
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
     failwith
       "rev_map_i_start2: \
        the two list arguments should have the same length" in
  loop [] start l1 l2
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let mm_error = "" in

  let get_mm_value () =
    let mm =
      match get_value "Function" with
      | "min" -> "1"
      | "max" -> "2"
      | s ->
        Say.warning (
          Printf.sprintf
            "MinMax block with Function %s not yet supported" s);
        mm_error in
    Ss mm in

  let mm = get_mm_value () in

  if mm = Ss mm_error
  then Genr_not_yet_translated.genr block_id genr_info else

  let zcr = Genr_utilities.get_zero_crossing_value genr_info
  and sample_time = Genr_utilities.get_sample_time_value genr_info in

  let nin_string = get_value "Inputs" in
  let nin_int = int_of_string nin_string in
  let nin = Ss nin_string in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let scicos_parameters =
      (Si "mm", mm), [ Si "nin", nin; Si "zcr", zcr ] in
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
    and max_min_name = "max_min" in

    let split_event =
      Genr_utilities.split_event_in_scsm0 split_event_name (1, nin_int) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, nin_int + 1) in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in

    let max_min =
      let nports = (nin_int, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 max_min_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "mm", Scicos_value mm;
             Scicos_arg "nin", Scicos_value nin;
             Scicos_arg "zcr", Scicos_value zcr;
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

    let samphold_max_min_links =
      rev_map_i_start 1
        (fun i samphold_port_name ->
         add_link_in_scsm0 samphold_port_name 1 max_min_name i [])
        samphold_names in

    let samphold_split_links =
      rev_map_i_start 1
        (fun i samphold_port_name ->
         add_event_link_in_scsm0 split_event_name i samphold_port_name 1 [])
        samphold_names in

    let links = [
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 split_event_name 1 [];
      add_link_in_scsm0 max_min_name 1 out_port_name 1 [];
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
      max_min;
      in_links;
      samphold_max_min_links;
      samphold_split_links;
      links;
    ] in

    super_block_in_scsm0 block_id super_body
(*
  | s ->
    Say.warning (
      Printf.sprintf "MinMax block with sample time %s not yet supported" s);
    Genr_not_yet_translated.genr block_id genr_info
*)
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
