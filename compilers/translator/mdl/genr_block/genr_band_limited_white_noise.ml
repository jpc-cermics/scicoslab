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

(* $Id: genr_band_limited_white_noise.ml 5389 2013-06-27 14:58:04Z ramin $ *)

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
  let typ = "1"
  and flag = "1"
  and a = "0" in
  let ts = get_value "Ts"
  and cov = get_value "Cov" in
  let b = Printf.sprintf "sqrt(%s) ./sqrt(%s)" cov ts
  and seed_c = Printf.sprintf "[%s,0]" (get_value "seed") in


  let out_port_name = "out"
  and sample_clock_name = "sample_clock"
  and rand_name = "rand" in

  let out_port =
    Genr_utilities.out_port_in_scsm0 out_port_name "1" (1, 0) in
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
