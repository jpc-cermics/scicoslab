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

(* $Id$ *)

(* From explicit syntax with Simulink-style lines to
   splitting blocks with Scicos-style lines. *)

val split_block_type : Mdl_basics_explicit_ast.explicit_block_type
;;

val split_model :
  Mdl_implementation_explicit_ast.explicit_model ->
  Mdl_implementation_explicit_ast.explicit_model
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
