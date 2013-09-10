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
  Mdl_basics_explicit_ast.Explicit_block_type DiscreteTransferFcn
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let sample_time = Genr_utilities.get_sample_time_value genr_info in

  let get_component n =
    Printf.sprintf "poly (mtlb_fliplr (%s), \"z\", \"coeff\")" n in

  let num = Sv (get_component (get_value "Numerator"))
  and den = Sv (get_component (get_value "Denominator")) in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let scicos_parameters = (Si "num", num), [ Si "den", den ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | Ss _ | Sv _ ->

    let in_port_name = "in"
    and out_port_name = "out"
    and dlr_name = "dlr"
    and sample_clock_name = "sample_clock" in

    let in_port =
      Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (2, 0) in
    let dlr =
      let nports = (1, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 dlr_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "num", Scicos_value num;
             Scicos_arg "den", Scicos_value den;
           ]
           [] blk0 genr_info)
        nports
        (1, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (1, 1) in

    let links = [
      Genr_utilities.add_link_in_scsm0 in_port_name 1 dlr_name 1 [];
      add_link_in_scsm0 dlr_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 dlr_name 1 [];
    ] in

    let super_body = [
      in_port;
      out_port;
      dlr;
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
