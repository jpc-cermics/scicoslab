(***********************************************************************)
(*                                                                     *)
(*                           ScicosLab                                 *)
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

(* $Id: source_to_ast.mli 836 2013-04-04 10:30:23Z weis $ *)

(*
val read_source_lexbuf :
  Format.formatter -> Format.formatter ->
  Lexing.lexbuf -> Ast.file
;;
*)

val implementation_file :
  Format.formatter -> Myformat.formatter ->
  Path.file_name -> Mtlb_ast.ast 
;;

val file :
  Format.formatter -> Myformat.formatter ->
  Path.file_name -> Mtlb_ast.ast 
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
