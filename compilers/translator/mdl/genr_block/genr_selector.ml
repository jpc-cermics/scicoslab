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
  Mdl_basics_explicit_ast.Explicit_block_type Selector
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let sample_time = Genr_utilities.get_sample_time genr_info in

  let get_value = Genr_utilities.get_value_string genr_info in
  let number_of_dimensions = get_value "NumberOfDimensions"
  and index_mode = get_value "IndexMode"
  and index_options = get_value "IndexOptions"
  and indices = get_value "Indices" in

  let get_ind () = match index_mode with
                  | "One-based" -> indices
                  | _ -> Printf.sprintf "(%s)+1" indices
  in

  match number_of_dimensions, index_options with
  | "1", "Index vector (dialog)" ->
    (
    match sample_time with
    | "-1" ->
      let scicos_parameters = (Si "ind", Sv (get_ind ())), [] in
      list [
        Instantiate_block (block_id, scicos_block_type);
        Set_block_parameters (block_id, scicos_parameters);
      ]

    | _ ->

      let in_port_name = "in"
      and out_port_name = "out"
      and samphold_name = "samphold"
      and extractor_name = "extractor"
      and sample_clock_name = "sample_clock" in

     let inherit_data_type = "-1" in

      let in_port =
        Genr_utilities.in_port_in_scsm0 in_port_name "1" (0, 0) in
      let out_port =
        Genr_utilities.out_port_in_scsm0 out_port_name "1" (3, 0) in
      let samphold =
        Genr_utilities.samphold_in_scsm0 samphold_name inherit_data_type (1, 0) in
      let extractor =
        let nports = (1, 1) in
        Genr_utilities.
        add_block_body_in_scsm0 extractor_name
          (genr_instructions_for mdl_block_type
             [
               Scicos_arg "ind", Scicos_value (get_ind ());
             ]
             [] blk0 genr_info)
          nports
          (2, 0) in
      let sample_clock =
        Genr_utilities.sample_clock_in_scsm0
          sample_clock_name sample_time (1, 1) in

      let links = [
        Genr_utilities.add_link_in_scsm0 in_port_name 1 samphold_name 1 [];
        add_link_in_scsm0 samphold_name 1 extractor_name 1 [];
        add_link_in_scsm0 extractor_name 1 out_port_name 1 [];
        Genr_utilities.add_event_link_in_scsm0
          sample_clock_name 1 extractor_name 1 [];
      ] in

      let super_body = [
        in_port;
        out_port;
        samphold;
        extractor;
         sample_clock;
        links;
      ] in

    super_block_in_scsm0 block_id super_body
    )
  | t1, t2 ->  
    Say.warning
      (Printf.sprintf "Selector Simulink block translation: \
      Case of number of dimensions %s and index options %s not yet implemented" t1 t2);
       Genr_not_yet_translated.genr block_id genr_info
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
