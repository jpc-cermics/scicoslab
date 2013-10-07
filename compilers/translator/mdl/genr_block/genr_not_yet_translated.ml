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

open Mdl_deep_ast
open Concat_list
open Instructions
open Genr_utils
open Genr_block
open Mdl_translation
open Genr_utilities
;;

let mdl_block_type =
  Mdl_translation.not_yet_translated_block_type
;;

let genr block_id genr_info =

(** A fake block for a regular block that does not have a generator yet. *)
  let blk_ident = Sbi "blk1" in
  let ports_desc = genr_info.Genr_block.block_ports_description in
  let nin, nout = ports_desc.Mdl_deep_ast.port_nin, ports_desc.port_nout
  and ebp_table = genr_info.block_arguments
  and explicit_block_type = genr_info.block_explicit_type in

  let block_type_name =
    Mdl_basics_to_explicit_ast.name_of_explicit_block_type
      explicit_block_type in

  let diagram1 = Sdi "scsm1" in

  let genr_inputs nin =
    let rec loop accu = function
    | 0 -> accu
    | n ->
      let scicos_parameters =
        (Si "prt", Ss (string_of_int n)), [
        (Si "otsz", Ss "-1");
        (Si "ot", Ss "-1");
      ] in
      let lst = [
        Instantiate_block (blk_ident, scicos_input_port_type);
        Set_block_parameters (blk_ident, scicos_parameters);
        Set_block_origin (blk_ident, {
          sp_x =
            Mdl_translation.diagram_left_margin;
          sp_y =
            diagram_bottom_margin +.
            block_vertical_spacing *. (float (n - 1));
        });
        Set_block_size (blk_ident, default_block_port_size);
        genr_add_dummy_block diagram1 blk_ident;
      ] in
      loop (cons_list lst accu) (n - 1) in
    loop (list []) nin in

  let genr_outputs nout =
    let rec loop accu = function
    | 0 -> accu
    | n ->
      let lst = [
        Instantiate_block (blk_ident, scicos_output_port_type);
        Set_block_parameters (
          blk_ident, (
            (host_ident "prt",
             Ss (host_string_of_deep_value (Deep_int (string_of_int n)))),
            [])
        );
        Set_block_origin (blk_ident, {
          sp_x = diagram_right_margin;
          sp_y =
            diagram_bottom_margin +.
            block_vertical_spacing *. (float (n - 1));
        });
        Set_block_size (blk_ident, block_port_size);
        genr_add_dummy_block diagram1 blk_ident;
      ] in
      loop (cons_list lst accu) (n - 1) in
    loop (list []) nout in

  let add_context_instruction code =
    let context = scicos_evaluation_context ebp_table in
    match context with
    | [] -> code
    | binding :: bindings ->
      let context = Context_info (binding, bindings) in
      Set_diagram_context (diagram1, context) :: code in

  let lst =
    Instructions.Instantiate_super_block block_id ::
    Set_block_icon_text (block_id,
      block_type_name ^ not_yet_translated_block_mark) ::
    Instantiate_diagram diagram1 ::
    Set_diagram_name (diagram1, block_type_name) ::
    add_context_instruction [] in

  let inputs = genr_inputs nin in
  let outputs = genr_outputs nout in
  cons_list lst
    (concat inputs
      (concat outputs
        (list [ Instructions.Fill_super_block (block_id, diagram1); ])))
;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
