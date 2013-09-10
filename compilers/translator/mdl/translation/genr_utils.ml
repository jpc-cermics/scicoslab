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

let scicoslab_id id = id;;

let scicoslab_ident id = Instructions.Si (scicoslab_id id);;
let scicoslab_block_ident id = Instructions.Sbi (scicoslab_id id);;
let scicoslab_diagram_ident id = Instructions.Sdi (scicoslab_id id);;
let scicoslab_block_tag_ident id = Instructions.Sbti (scicoslab_id id);;
let scicoslab_function_ident id = Instructions.Sfi (scicoslab_id id);;

let scicoslab_block level =
  scicoslab_block_ident (Printf.sprintf "blk%d" level)
;;

let scicoslab_diagram level =
  scicoslab_diagram_ident (Printf.sprintf "scsm%d" level)
;;

let next_block_level level =
  let level = level + 1 in
  level, scicoslab_block level
;;

let blk = scicoslab_block_ident "blk";;
let blk0 = scicoslab_block 0;;
let blk1 = scicoslab_block 1;;
let scsm = scicoslab_diagram_ident "scsm";;
let scsm0 = scicoslab_diagram 0;;
let scsm1 = scicoslab_diagram 1;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
