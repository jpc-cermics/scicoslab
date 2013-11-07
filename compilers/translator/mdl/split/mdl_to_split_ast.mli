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

val treat_simulink_ast :
  Mdl_ast.simulink_file ->
  Mdl_explicit_ast.explicit_simulink_file
;;

val read_mdl_file : Path.explicit_file_name ->
  Mdl_explicit_ast.explicit_simulink_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
