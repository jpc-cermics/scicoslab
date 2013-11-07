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
  Mdl_ast.simulink_file -> Instructions.code
;;

val read_mdl_file : Path.explicit_file_name -> Instructions.code;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
