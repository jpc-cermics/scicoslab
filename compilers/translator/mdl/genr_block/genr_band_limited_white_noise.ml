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

open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_source_type "Band-Limited White Noise."
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in
  let typ = Instructions.Ss "1"
  and flag = Ss "1"
  and a = Ss "0" in
  let ts_string = get_value "Ts"
  and cov_string = get_value "Cov" in
  let ts = Instructions.Sv ts_string
  and b =
    Sv (Printf.sprintf "sqrt (%s) ./ sqrt (%s)" cov_string ts_string)
  and seed_c =
    Sv (Printf.sprintf "[%s, 0]" (get_value "seed")) in

  let out_port_name = "out"
  and sample_clock_name = "sample_clock"
  and rand_name = "rand" in

  let out_port =
    Genr_utilities.out_port_in_scsm0 out_port_name 1 (1, 0) in
  let rand =
    let nports = (0, 1) in
    Genr_utilities.
    add_block_body_in_scsm0 rand_name
      (genr_instructions_for mdl_block_type
         [
             Scicos_arg "typ", Scicos_value typ;
             Scicos_arg "flag", Scicos_value flag;
             Scicos_arg "a", Scicos_value a;
             Scicos_arg "b", Scicos_value b;
             Scicos_arg "seed_c", Scicos_value seed_c;
         ]
         [] blk0 genr_info)
      nports
      (0, 0) in
   let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name ts (0, 1) in

  let links = [
    add_link_in_scsm0  rand_name 1 out_port_name 1 [];
    Genr_utilities.add_event_link_in_scsm0
      sample_clock_name 1  rand_name 1 [];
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
