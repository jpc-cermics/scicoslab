(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: genr_utils.ml 4476 2011-03-30 17:58:53Z weis $ *)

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
