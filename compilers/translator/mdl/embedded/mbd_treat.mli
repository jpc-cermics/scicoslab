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

val print_globals :
  Format.formatter -> Mbd_splice_ast.expression array -> unit
;;

val treat_file : string -> (string list * Mbd_ast.operator list);;
val treat_string : string -> (string list * Mbd_ast.operator list);;
