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

val implementation_to_explicit_ast :
  Mdl_interface_explicit_ast.explicit_interfaces ->
  Mdl_deep_ast.deep_implementation ->
  Mdl_explicit_ast.explicit_mdl_file
;;

(*val read_mdl_implementation_marshaled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file
;;

val write_mdl_implementation_marshaled_file : Path.file_name ->
  Mdl_explicit_ast.explicit_mdl_file -> unit
;;
(** Reading/writing MDL (pre)compiled implementation file. *)
*)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
