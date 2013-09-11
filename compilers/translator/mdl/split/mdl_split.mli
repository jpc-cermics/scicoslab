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

val split_model :
  Mdl_implementation_explicit_ast.explicit_model ->
  Mdl_implementation_explicit_ast.explicit_model
;;

val split_library :
  Mdl_implementation_explicit_ast.explicit_model ->
  Mdl_implementation_explicit_ast.explicit_model
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
