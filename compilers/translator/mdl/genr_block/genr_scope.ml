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
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type Scope
;;

let scicos_block_type = scicos_block_type_for mdl_block_type;;

let list_init n f =
  let rec loop accu = function
  | 0 -> accu
  | n -> loop (f n :: accu) (n - 1) in
  loop [] n
;;

let genr block_id genr_info =

  let get_bound bound_string =
    let ib = Scanf.Scanning.from_string bound_string in
    let rec loop accu =
      if Scanf.Scanning.end_of_input ib then List.rev accu else
      try
        Scanf.bscanf ib "%s@~" (fun s -> loop (s :: accu)) with
      | Scanf.Scan_failure s
      | Failure s ->
        Say.fatal_error
          (Printf.sprintf
             "Genr_scope.genr: while scanning %S, encountered %s"
             bound_string s) in
    Printf.sprintf "[%s]" (String.concat "; " (loop [])) in

  let num_in_ports = get_value_int genr_info "NumInputPorts"
  and y_min = get_bound (get_value_string genr_info "YMin")
  and y_max = get_bound (get_value_string genr_info "YMax")
  and time_range = get_value_string genr_info "TimeRange"
  and location = get_value_int_vector genr_info "Location"
  and name = genr_info.block_explicit_name in

  let string_of_int_pair (x, y) =
    Printf.sprintf "[ %d; %d ]" x y in

  let per =
    if time_range = "auto" then "_final_simulation_time" else time_range
  and sz =
    string_of_int_pair
      (location.(2) - location.(0), location.(3) - location.(1))
  and og =
    string_of_int_pair (location.(0), location.(1)) in
      (* loc(1:2)  // this is probably wrong- must be height-loc(2)+-sz(2) *)

  let clrs = (Si "clrs", Ss "[ 1, 3, 5, 7, 9, 11, 13, 15 ]") in
  let other_params = [
    (Si "win", Ss "-1");
    (Si "wpos", Sv og);
    (Si "wdim", Sv sz);
    (Si "ymin", Sv y_min);
    (Si "ymax", Sv y_max);
    (Si "per", Sv per);
    (Si "N", Ss "15");
    (Si "heritance", Ss "1");
(*    (Si "nom", Ss (Mdl_translation.matlab_script_of_name name)); *)
    (Si "nom", Ss name);
  ] in

  let scicos_block_type, scicos_parameters =
    match num_in_ports with
    | 1 ->
      scicos_block_type,
      (clrs, other_params)
    | _ ->
      let in_sizes =
        list_init num_in_ports (fun i -> string_of_int (- i)) in
      let sizes =
        let sz = String.concat ", " in_sizes in
        Printf.sprintf "[ %s ]" sz in
      (Sbt "CMSCOPE"),
      ((Si "in", Sv sizes),
       (clrs :: other_params)) in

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
