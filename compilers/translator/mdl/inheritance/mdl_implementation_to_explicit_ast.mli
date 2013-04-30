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

val implementation_to_explicit_ast :
  Mdl_interfa
ce_explicit_ast.explicit_interfaces ->
  Mdl_deep_ast.deep_implementation ->
  Mdl_explicit_ast.explicit_mdl_file
;;
