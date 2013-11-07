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

let pass =
  Mdl_ast_to_deep_ast.simulink_file_to_deep_ast
;;

let treat_simulink_ast = pass;;

let read_mdl_file explicit_fname =
  let simulink_file = Mdl_to_ast.read_mdl_file explicit_fname in
  pass simulink_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
