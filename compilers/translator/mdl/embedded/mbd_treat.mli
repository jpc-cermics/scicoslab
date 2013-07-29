(***********************************************************************)
(*                                                                     *)
(*                        Caml examples                                *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                        INRIA Rocquencourt                           *)
(*                                                                     *)
(*  Copyright (c) 1994-2011, INRIA                                     *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  Distributed under the BSD license.                                 *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

val set_debug : unit -> unit;;

val treat_file : Path.file_name -> Mbd_deep_ast.expression;;
val treat_string : string -> Mbd_deep_ast.expression;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
