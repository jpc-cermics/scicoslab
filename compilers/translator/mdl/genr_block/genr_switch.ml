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

(* $Id$ *)

open Mdl_block_types
open Mdl_basics_explicit_ast
open Concat_list
open Instructions
open Genr_block
open Genr_utils
open Genr_utilities
;;

let scicos_block_type = Sbt "SWITCH2_s";;

let genr id desc =

  let sample_time = Genr_utilities.get_sample_time desc in

  if sample_time <> "-1" then begin
    Genr_utilities.warning "Not inherited Logic blocks are not supported";
    Genr_not_yet_translated.genr id desc
  end else

  let zcr = Genr_utilities.get_zero_crossing desc
  and out_data_type = Genr_utilities.get_out_data_type desc
  and criteria = get_value_string desc "Criteria" in

  let default_criteria = "u2 >= Threshold" in

  let rec get_op criteria =
    match criteria with
    | _ when criteria = default_criteria -> 0
    | "u2 > Threshold" -> 1
    | "u2 ~= 0" -> 2
    | s ->
      Genr_utilities.warning
        (Printf.sprintf
           "Unsupported criterion in Switch block: \
            using %S instead of %S."
           default_criteria s);
      get_op default_criteria in

  let op = get_op criteria in

  let thresh =
    if op = 2 then "0" else get_value_string desc "Threshold" in

  let scicos_parameters =
    (Si "ot", Sv out_data_type),
    [
      Si "rule", Sv (string_of_int op);
      Si "thra", Sv thresh;
      Si "nzz", Sv zcr;
    ] in

  list [
    Instantiate_block (id, scicos_block_type);
    Set_block_parameters (id, scicos_parameters);
  ]
;;

add_translator (Explicit_block_type Switch) genr
;;
