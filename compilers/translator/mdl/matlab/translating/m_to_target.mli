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

(* $Id$ *)

(** The procedures to translate MatLab code to Scicoslab code. *)

val print : Format.formatter -> Path.explicit_file_name -> unit
(** Reads a MatLab file, translates it to the target language and prints
    the translation onto the formatter argument. *)
;;

val translate_expression : string -> string
(** Reads a string that contains a MatLab expression and
    returns its translation to ScicosLab as a string. *)
;;

val translate_script : string -> string
(** Reads a string that contains a MatLab expression and
    returns its translation to ScicosLab as a string. *)
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
