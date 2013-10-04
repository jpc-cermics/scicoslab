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

val scicos_input_port_type : Instructions.scicos_block_type;;
val scicos_output_port_type : Instructions.scicos_block_type;;
val scicos_annotation_type : Instructions.scicos_block_type;;
val host_id : 'a -> 'a;;
val host_ident : string -> Instructions.host_ident;;
val host_block_ident : string -> Instructions.host_block_ident;;
val host_diagram_ident : string -> Instructions.host_diagram_ident;;
val host_block_tag_ident :
  string -> Instructions.host_block_tag_ident;;
val host_function_ident :
  string -> Instructions.host_function_ident;;
val host_block : int -> Instructions.host_block_ident;;
val host_diagram : int -> Instructions.host_diagram_ident;;
val next_block_level : int -> int * Instructions.host_block_ident;;
val blk : Instructions.host_block_ident;;
val blk0 : Instructions.host_block_ident;;
val blk1 : Instructions.host_block_ident;;
val scsm : Instructions.host_diagram_ident;;
val scsm0 : Instructions.host_diagram_ident;;
val scsm1 : Instructions.host_diagram_ident;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
