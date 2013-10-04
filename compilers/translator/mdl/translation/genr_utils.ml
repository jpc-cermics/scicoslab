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

let scicos_input_port_type = Instructions.Sbt "IN_f";;
let scicos_output_port_type = Instructions.Sbt "OUT_f";;
let scicos_annotation_type = Instructions.Sbt "TEXT_f";;

let host_id id = id;;

let host_ident id = Instructions.Si (host_id id);;
let host_block_ident id = Instructions.Sbi (host_id id);;
let host_diagram_ident id = Instructions.Sdi (host_id id);;
let host_block_tag_ident id = Instructions.Sbti (host_id id);;
let host_function_ident id = Instructions.Sfi (host_id id);;

let host_block level =
  host_block_ident (Printf.sprintf "blk%d" level)
;;

let host_diagram level =
  host_diagram_ident (Printf.sprintf "scsm%d" level)
;;

let next_block_level level =
  let level = level + 1 in
  level, host_block level
;;

let blk = host_block_ident "blk";;
let blk0 = host_block 0;;
let blk1 = host_block 1;;
let scsm = host_diagram_ident "scsm";;
let scsm0 = host_diagram 0;;
let scsm1 = host_diagram 1;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
