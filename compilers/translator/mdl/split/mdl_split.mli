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

(* From explicit syntax with Simulink-style lines to
   splitting blocks with Scicos-style lines. *)

val split_block_type : Mdl_basics_explicit_ast.explicit_block_type
;;

val split_explicit_ast :
  Mdl_explicit_ast.explicit_simulink_file ->
  Mdl_explicit_ast.explicit_simulink_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
