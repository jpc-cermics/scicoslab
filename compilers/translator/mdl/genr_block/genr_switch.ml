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
open Genr_block
open Genr_utilities
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type Switch
;;

let scicos_block_type = scicos_block_type_for mdl_block_type;;

let genr block_id genr_info =

  let sample_time = Genr_utilities.get_sample_time_value genr_info in

  match sample_time with
  | Ss "-1" | Sv "-1" ->
    let zcr = Genr_utilities.get_zero_crossing_value genr_info
    and out_data_type = Genr_utilities.get_out_data_type_value genr_info
    and criteria = Sv (get_value_string genr_info "Criteria") in

  let default_criteria_string = "u2 >= Threshold" in
  let default_criteria = Ss default_criteria_string in

  let rec get_op criteria =
    match criteria with
    | (Ss c | Sv c) when c = default_criteria_string -> 0
    | Ss "u2 > Threshold" | Sv "u2 > Threshold" -> 1
    | Ss "u2 ~= 0" | Sv "u2 ~= 0" -> 2
    | Ss c | Sv c ->
      Genr_utilities.warning
        (Printf.sprintf
           "Unsupported criterion in Switch block: \
            using %S instead of %S."
           default_criteria_string c);
      get_op default_criteria in

  let op_int = get_op criteria in

  let thresh =
    if op_int = 2
    then Ss "0"
    else Sv (get_value_string genr_info "Threshold") in

  let op = Ss (string_of_int op_int) in

  let scicos_parameters =
    (Si "ot", out_data_type),
     [
       Si "rule", op;
       Si "thra", thresh;
       Si "nzz", zcr;
     ] in

  list [
    Instantiate_block (block_id, scicos_block_type);
    Set_block_parameters (block_id, scicos_parameters);
  ]

 | Ss _ | Sv _ ->
    Genr_utilities.warning "Not inherited Switch block is not supported";
    Genr_not_yet_translated.genr block_id genr_info
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
