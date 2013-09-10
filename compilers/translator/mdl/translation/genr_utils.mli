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

val scicos_input_port_type : Instructions.scicos_block_type
val scicos_output_port_type : Instructions.scicos_block_type
val scicos_annotation_type : Instructions.scicos_block_type
val scicoslab_id : 'a -> 'a
val scicoslab_ident : string -> Instructions.scicoslab_ident
val scicoslab_block_ident : string -> Instructions.scicoslab_block_ident
val scicoslab_diagram_ident : string -> Instructions.scicoslab_diagram_ident
val scicoslab_block_tag_ident :
  string -> Instructions.scicoslab_block_tag_ident
val scicoslab_function_ident :
  string -> Instructions.scicoslab_function_ident
val scicoslab_block : int -> Instructions.scicoslab_block_ident
val scicoslab_diagram : int -> Instructions.scicoslab_diagram_ident
val next_block_level : int -> int * Instructions.scicoslab_block_ident
val blk : Instructions.scicoslab_block_ident
val blk0 : Instructions.scicoslab_block_ident
val blk1 : Instructions.scicoslab_block_ident
val scsm : Instructions.scicoslab_diagram_ident
val scsm0 : Instructions.scicoslab_diagram_ident
val scsm1 : Instructions.scicoslab_diagram_ident

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
