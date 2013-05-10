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

(* $Id: genr_abs.ml 5365 2013-05-07 13:54:20Z weis $ *)

open Mdl_block_types
open Concat_list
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

    let sample_time = Genr_utilities.get_sample_time genr_info 
    and maxi = get_value "Maximum" 
    and mini = get_value "Minimum" 
    and seed = get_value "Seed" in

    let get_b mini maxi = Printf.sprintf "(%s) - (%s)" maxi mini
    and get_seed seed = Printf.sprintf "[%s,0]" seed in 

    let out_port_name = "out"
    and rand_name = "rand"
    and sample_clock_name = "sample_clock" in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (1, 0) in
    let rand =
      let nports = (0, 1) in
      Genr_utilities.
      add_block_body_in_scsm0 rand_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "typ", Scicos_value "1";
             Scicos_arg "flag", Scicos_value "0";
             Scicos_arg "a", Scicos_value mini;
             Scicos_arg "b", Scicos_value (get_b mini maxi);
             Scicos_arg "seed_c", Scicos_value (get_seed seed);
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
