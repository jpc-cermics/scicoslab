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

(* $Id: genr_abs.ml 5389 2013-05-12 14:58:04Z ramin $ *)

open Mdl_block_types
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_source_type "XY scope."
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in
  let nbr_curves = "1"
  and clrs = "5"
  and siz = "1"
  and win = "-1"
  and wpos = "[ ]"
  and wdim = "[400, 600]"
  and xmin = get_value "xmin"
  and xmax = get_value "xmax"
  and ymin = get_value "ymin"
  and ymax = get_value "ymax"
  and n = "2"
  and st = get_value "st" in

  let get_st () = 
    match st with
    | "-1" ->  Say.warning
                 "XY Graph Simulink block translation: \
         inherited sample time not supported; using 0.01"; "0.01"
    | ty -> ty
  in
 
    let in_port1_name = "in1"
    and in_port2_name = "in2"
    and sample_clock_name = "sample_clock"
    and cscopxy_name = "cscopxy" in

    let in_port1 =
      Genr_utilities.in_port_in_scsm0 in_port1_name "1" (0, 1) in
    let in_port2 =
      Genr_utilities.in_port_in_scsm0 in_port2_name "2" (0, 0) in
    let cscopxy =
      let nports = (2, 0) in
      Genr_utilities.
      add_block_body_in_scsm0 cscopxy_name
        (genr_instructions_for mdl_block_type
           [
             Scicos_arg "nbr_curves", Scicos_value nbr_curves;
             Scicos_arg "clrs", Scicos_value clrs;
             Scicos_arg "siz", Scicos_value siz;
             Scicos_arg "win", Scicos_value win;
             Scicos_arg "wpos", Scicos_value wpos;
             Scicos_arg "wdim", Scicos_value wdim;
             Scicos_arg "xmin", Scicos_value xmin;
             Scicos_arg "xmax", Scicos_value xmax;
             Scicos_arg "ymin", Scicos_value ymin;
             Scicos_arg "ymax", Scicos_value ymax;
             Scicos_arg "N", Scicos_value n;
           ]
           [] blk0 genr_info)
        nports
        (1, 0) in
    let sample_clock =
      Genr_utilities.sample_clock_in_scsm0
        sample_clock_name (get_st ()) (1, 1) in

 
    let links = [
      add_link_in_scsm0 in_port1_name 1 cscopxy_name 1 [];
      add_link_in_scsm0 in_port2_name 1 cscopxy_name 2 [];
      Genr_utilities.add_event_link_in_scsm0
        sample_clock_name 1 cscopxy_name 1 [];
    ] in

    let super_body = [
      in_port1;
      in_port2;
      cscopxy;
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
