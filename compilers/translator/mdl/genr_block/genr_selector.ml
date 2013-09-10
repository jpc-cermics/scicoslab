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
  Mdl_basics_explicit_ast.Explicit_block_type Selector
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in
  let sample_time = Genr_utilities.get_sample_time_value genr_info in

  let number_of_dimensions_name = "NumberOfDimensions"
  and index_mode_name = "IndexMode"
  and index_options_name = "IndexOptions"
  and indices_name = "Indices"
  and elements_name = "Elements" in

  let default_number_of_dimensions_value = Ss "1"
  and default_index_options_value = Ss "Index vector (dialog)" in

  let number_of_dimensions =
    if Genr_utilities.exists_argument genr_info number_of_dimensions_name
    then
      Sv (Genr_utilities.get_value_string genr_info number_of_dimensions_name)
    else
      default_number_of_dimensions_value

  and index_mode =
    Ss (Genr_utilities.get_value_string genr_info index_mode_name)

  and index_options =
    if Genr_utilities.exists_argument genr_info index_options_name
    then
      Sv (Genr_utilities.get_value_string genr_info index_options_name)
    else
      default_index_options_value

  and indices_string =
    if Genr_utilities.exists_argument genr_info indices_name
    then get_value indices_name
    else get_parameter_value_string genr_info elements_name in

  let ind =
    match index_mode with
    | Ss "One-based" | Sv "One-based" -> Ss indices_string
    | Ss _ | Sv _ -> Sv (Printf.sprintf "(%s) + 1" indices_string) in

  match number_of_dimensions, index_options with
  | ((Ss "1" | Sv "1"),
     index_options) when index_options = default_index_options_value ->
    begin match sample_time with
    | Ss "-1" | Sv "-1" ->
      let scicos_parameters = (Si "ind", ind), [] in
      list [
        Instantiate_block (block_id, scicos_block_type);
        Set_block_parameters (block_id, scicos_parameters);
      ]

    | Ss _ | Sv _ ->

      let in_port_name = "in"
      and out_port_name = "out"
      and samphold_name = "samphold"
      and extractor_name = "extractor"
      and sample_clock_name = "sample_clock" in

      let inherit_data_type = Ss "-1" in

      let in_port =
        Genr_utilities.in_port_in_scsm0 in_port_name 1 (0, 0) in
      let out_port =
        Genr_utilities.out_port_in_scsm0 out_port_name 1 (3, 0) in
      let samphold =
        Genr_utilities.samphold_in_scsm0
          samphold_name inherit_data_type (1, 0) in
      let extractor =
        let nports = (1, 1) in
        Genr_utilities.
        add_block_body_in_scsm0 extractor_name
          (genr_instructions_for mdl_block_type
             [
               Scicos_arg "ind", Scicos_value ind;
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
          sample_clock_name 1 samphold_name 1 [];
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
    end
  | (Ss t1 | Sv t1), (Ss t2 | Sv t2) ->
    Say.warning
      (Printf.sprintf "Selector Simulink block translation: \
         Case of number of dimensions %s and index options %s \
         is not yet implemented" t1 t2);
    Genr_not_yet_translated.genr block_id genr_info
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
