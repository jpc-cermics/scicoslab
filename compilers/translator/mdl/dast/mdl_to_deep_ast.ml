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

let read_mdl_file fname =
  let mdl_file = Mdl_to_ast.read_mdl_file fname in
  Mdl_ast_to_deep_ast.mdl_file_to_deep_ast mdl_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
