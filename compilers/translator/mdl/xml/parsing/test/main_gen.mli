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

(* $Id: main_gen.mli 5890 2013-09-10 00:20:33Z weis $ *)

val do_phase : string -> ('a -> Path.file_name -> unit) -> 'a -> Path.file_name -> unit
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
