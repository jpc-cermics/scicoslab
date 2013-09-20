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

val set_debug : unit -> unit;;

val treat_file : Path.explicit_file_name -> Mbd_deep_ast.expression;;
val treat_string : string -> Mbd_deep_ast.expression;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
