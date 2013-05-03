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

(** From MDL file to compiled file. *)

val write_interface_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file -> unit
;;
val read_interface_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file
;;

val write_implementation_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file -> unit
;;
val read_implementation_compiled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file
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
