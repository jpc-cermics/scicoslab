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

open Genr_utils
open Instructions
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_source_type "Repeating Sequence Interpolated"
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let meth = Instructions.Ss "1"
  and xx = Instructions.Sv (get_value "TimeValues")
  and yy = Sv (get_value "OutValues")
  and periodic_option = Ss "y"
  and graf = Ss "n" in

  let out_port_name = "out"
  and curv_c_name = "curv_c"
  and sample_clock_name = "sample_clock" in

  let sample_time = Genr_utilities.get_sample_time_value genr_info in

  let sample_time =
    match sample_time with
    | Ss "-1" | Sv "-1" -> Ss "0"
    | Ss _ | Sv _ as t -> t in

  let out_port =
    Genr_utilities.out_port_in_scsm0 out_port_name 1 (1, 0) in
  let curv_c =
    let nports = (0, 1) in
    Genr_utilities.
    add_block_body_in_scsm0 curv_c_name
      (genr_instructions_for mdl_block_type
         [
           Scicos_arg "Method", Scicos_value meth;
           Scicos_arg "xx", Scicos_value xx;
           Scicos_arg "yy", Scicos_value yy;
           Scicos_arg "PeriodicOption", Scicos_value periodic_option;
           Scicos_arg "graf", Scicos_value graf;
         ]
         [] blk0 genr_info)
      nports
      (0, 0) in
  let sample_clock =
    Genr_utilities.sample_clock_in_scsm0
      sample_clock_name sample_time (1, 1) in
  let links = [
    add_link_in_scsm0 curv_c_name 1 out_port_name 1 [];
    Genr_utilities.add_event_link_in_scsm0
      sample_clock_name 1 curv_c_name 1 [];
  ] in

  let super_body = [
    out_port;
    sample_clock;
    curv_c;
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
