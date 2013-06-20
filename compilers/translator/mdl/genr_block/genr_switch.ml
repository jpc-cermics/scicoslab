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

  let sample_time = Genr_utilities.get_sample_time genr_info in

  if sample_time <> "-1" then begin
    Genr_utilities.warning "Not inherited Switch block is not supported";
    Genr_not_yet_translated.genr block_id genr_info
  end else

  let zcr = Genr_utilities.get_zero_crossing genr_info
  and out_data_type = Genr_utilities.get_out_data_type genr_info
  and criteria = get_value_string genr_info "Criteria" in

  let default_criteria = "u2 >= Threshold" in

  let rec get_op criteria =
    match criteria with
    | c when c = default_criteria -> 0
    | "u2 > Threshold" -> 1
    | "u2 ~= 0" -> 2
    | c ->
      Genr_utilities.warning
        (Printf.sprintf
           "Unsupported criterion in Switch block: \
            using %S instead of %S."
           default_criteria c);
      get_op default_criteria in

  let op = get_op criteria in

  let thresh =
    if op = 2 then "0" else get_value_string genr_info "Threshold" in

  let scicos_parameters =
    (Si "ot", Sv out_data_type),
     [
       Si "rule", Ss (string_of_int op);
       Si "thra", Sv thresh;
       Si "nzz", Sv zcr;
     ] in

  list [
    Instantiate_block (block_id, scicos_block_type);
    Set_block_parameters (block_id, scicos_parameters);
  ]
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
