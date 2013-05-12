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
  Mdl_basics_explicit_ast.Explicit_block_source_type "Repeating table"
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in
  let meth = "1"
  and xx = get_value "rep_seq_t"
  and yy = get_value "rep_seq_y"
  and periodic_option = "y"
  and graf = "n" in


    let out_port_name = "out"
    and curv_c_name = "curv_c" in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (1, 0) in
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

    let links = [
      add_link_in_scsm0 curv_c_name 1 out_port_name 1 [];
      Genr_utilities.add_event_link_in_scsm0
        curv_c_name 1 curv_c_name 1 [];
    ] in

    let super_body = [
      out_port;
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
