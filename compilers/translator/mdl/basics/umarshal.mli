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

(* $Id: umarshal.ml 5890 2013-09-10 00:20:33Z weis $ *)

(** From MDL interface file to compiled interface file. *)

(** Reading/Writing files with marshalled values. *)
val of_to_file : unit ->
  (Path.file_name -> 'a) * (Path.file_name -> 'a -> unit)
;;
(** A consistent Marshal file reader/writer generator:
  [ of_to_file () ] returns a pair of functions that read/write values of any
  given type. The type of values read/written is fixed by the first usage of
  one of the functions of the resulting pair of functions. *)

val read_write_file : unit ->
  (Path.file_name -> 'a) * (Path.file_name -> 'a -> unit)
;;
(** An alias for [of_to_file]. *)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
