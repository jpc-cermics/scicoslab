(***********************************************************************)
(*                                                                     *)
(*                           Matlab Parser                             *)
(*                                                                     *)
(*          J.Ph Chancelier, Enpc/Cermics                              *)
(*                                                                     *)
(*  Copyright 2012-2013,                                               *)
(*  Ecole Nationale des ponts et chaussées                             *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* Entry points in the parser *)

val read_mtlb_file :
  Path.explicit_file_name -> Mtlb_ast.parsing Mtlb_ast.implementation_file;;
val read_mtlb_string :
  string -> Mtlb_ast.parsing Mtlb_ast.implementation_file;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
