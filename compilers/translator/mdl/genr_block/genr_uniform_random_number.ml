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
  Mdl_basics_explicit_ast.Explicit_block_type UniformRandomNumber
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

    let get_value = Genr_utilities.get_value_string genr_info in

    let sample_time = Genr_utilities.get_sample_time_value genr_info
    and maxi = Sv (get_value "Maximum")
    and mini = Sv (get_value "Minimum")
    and seed = Sv (Printf.sprintf "[%s, 0]" (get_value "Seed")) in

    let scicos_b =
      match maxi, mini with
      | (Ss mx | Sv mx), (Ss mi | Sv mi) ->
        Sv (Printf.sprintf "(%s) - (%s)" mx mi) in

    let out_port_name = "out"
    and rand_name = "rand"
    and sample_clock_name = "sample_clock" in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name 1 (1, 0) in
    let rand =
      let nports = (0, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 rand_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "typ", Scicos_value (Ss "1");
             Scicos_arg "flag", Scicos_value (Ss "0");
             Scicos_arg "a", Scicos_value mini;
             Scicos_arg "b", Scicos_value scicos_b;
             Scicos_arg "seed_c", Scicos_value seed;
           ]
           [] blk0 genr_info)
        nports
        (0, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name sample_time (0, 1) in

    let links = [
      add_link_in_scsm0 rand_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 rand_name 1 [];
    ] in

    let super_body = [
      out_port;
      rand;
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
