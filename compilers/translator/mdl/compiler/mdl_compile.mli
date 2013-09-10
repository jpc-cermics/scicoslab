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

(** From MDL interface file to compiled interface file. *)

val read_interface_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file
;;

val write_interface_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file -> unit
;;

(** From MDL file to (target language) compiled file. *)
val read_implementation_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file
;;

val write_implementation_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file -> unit
;;

val translate_implementation_compiled_file : Path.file_name -> unit
;;

val compile : Path.file_name -> unit
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
