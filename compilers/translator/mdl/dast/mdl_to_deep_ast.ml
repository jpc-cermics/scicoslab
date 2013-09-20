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

let read_mdl_file explicit_fname =
  let mdl_file = Mdl_to_ast.read_mdl_file explicit_fname in
  Mdl_ast_to_deep_ast.mdl_file_to_deep_ast mdl_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
