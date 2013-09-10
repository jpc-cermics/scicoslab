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

(** From explicit syntax with splitting blocks and Scicos-style lines,
   to real simport code.
*)

type block_name = string
and block_tag = Instructions.scicoslab_block_tag_ident
and translation_table = {
  mutable tag_count : int;
  mutable diagram_count : int;
  mutable block_count : int;
  mutable diagram_ident : Instructions.scicoslab_diagram_ident;
  mutable block_ident : Instructions.scicoslab_block_ident;
  table : (block_name, block_tag) Hashtbl.t;
}
;;

val not_yet_translated_block_name : string
;;

val not_yet_translated_block_type :
  Mdl_basics_explicit_ast.explicit_block_type
;;

val unknown_block_type : Mdl_basics_explicit_ast.explicit_block_type
;;

val not_yet_translated_block_mark : string;;

val diagram_left_margin : float;;
val diagram_right_margin : float;;
val diagram_bottom_margin : float;;
val block_vertical_spacing : float;;
val block_port_size : Instructions.scicos_size;;
val window_size : Instructions.scicos_size;;

val scicos_font_value : 'a -> Mdl_deep_ast.deep_value
;;
val scicos_font_size : 'a -> Mdl_deep_ast.deep_value
;;
val scicos_rgb : int -> int -> int -> Instructions.scicos_color
;;
val scicos_color : Mdl_deep_ast.deep_color -> Instructions.scicos_color
;;

val scicoslab_string_of_deep_value : Mdl_deep_ast.deep_value -> string
;;
val scicoslab_value_of_deep_value :
  Mdl_deep_ast.deep_value -> Instructions.scicoslab_value
;;

(*val matlab_script_of_name : string -> string;;*)

val scicoslab_deep_binding : Mdl_deep_ast.deep_binding -> string
;;

val scicos_evaluation_context :
  ('a, Mdl_deep_ast.deep_value Binding.ident_binding) Hash_table.t ->
  (Instructions.scicoslab_ident * Instructions.scicoslab_value) list

val new_translation_table : unit -> translation_table
;;

val get_diagram_ident :
  translation_table -> Instructions.scicoslab_diagram_ident
;;
val get_block_ident : translation_table -> Instructions.scicoslab_block_ident
;;
val get_block_tag : translation_table -> block_name -> block_tag
;;
(*
val set_diagram_ident :
  translation_table -> Instructions.scicoslab_diagram_ident
val set_block_ident : translation_table -> Instructions.scicoslab_block_ident
val set_block_tag : translation_table -> block_name -> block_tag -> unit
val new_diagram_ident :
  translation_table -> Instructions.scicoslab_diagram_ident
val new_block_ident : translation_table -> Instructions.scicoslab_block_ident
val new_block_tag :
  translation_table -> Instructions.scicoslab_block_tag_ident
*)
val genr_table : translation_table
;;
val reset_genr_table : translation_table -> unit
;;
val new_genr_diagram_ident : unit -> Instructions.scicoslab_diagram_ident
;;
val new_genr_block_ident : unit -> Instructions.scicoslab_block_ident
;;

val add_block :
  translation_table ->
  Instructions.scicoslab_diagram_ident ->
  Instructions.scicoslab_block_ident ->
  block_name -> Instructions.instruction
;;

val add_dummy_block :
  translation_table ->
  Instructions.scicoslab_diagram_ident ->
  Instructions.scicoslab_block_ident -> Instructions.instruction
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
