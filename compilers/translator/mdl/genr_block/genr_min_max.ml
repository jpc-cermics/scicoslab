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

(* $Id: genr_discrete_pulse_generator.ml 5339 2013-05-03 13:31:06Z weis $ *)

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

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let mm_error = "" in
  let get_mm () =
    match get_value "Function" with
    | "min" -> "1"
    | "max" -> "2"
    | s ->
      Say.warning (
        Printf.sprintf "MinMax block with Function %s not yet supported" s);
      mm_error in

  let mm = get_mm () in

  if mm = mm_error then Genr_not_yet_translated.genr block_id genr_info else

  let zcr = Genr_utilities.get_zero_crossing genr_info
  and sample_time = Genr_utilities.get_sample_time genr_info
  and nin = get_value "Inputs" in

  match sample_time with
  | "-1" when nin = "1" ->
    let scicos_parameters =
      (Si "mm", Sv mm), [ Si "nin", Sv nin; Si "zcr", Sv zcr ] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | "-1" ->

    let int_nin = int_of_string nin in

    let in_names, in_ports =
      Genr_utilities.in_ports_in_scm0 int_nin in

    let out_port_name = "out"
    and max_min_name = "max_min" in

    let out_port =
      Genr_utilities.out_port_in_scsm0 out_port_name "1" (2, 0) in

    let max_min =
      let nports = (int_nin, 1) in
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
        (1, 0) in

    let in_links =
      rev_map_i_start 1
        (fun i in_port_name ->
         add_link_in_scsm0 in_port_name 1 max_min_name i [])
        in_names in

    let links = [
      add_link_in_scsm0 max_min_name 1 out_port_name 1 [];
    ] in

    let in_ports = list_of_clist in_ports in

    let super_body =
    [
      in_ports;
      out_port;
      max_min;
      in_links;
      links;
    ] in

    super_block_in_scsm0 block_id super_body

  | s ->
    Say.warning (
      Printf.sprintf "MinMax block with sample time %s not yet supported" s);
    Genr_not_yet_translated.genr block_id genr_info
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
