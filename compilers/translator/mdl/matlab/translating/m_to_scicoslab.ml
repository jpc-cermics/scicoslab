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

let print = M_transl_to_scicoslab.translate_file;;
(** Reads a MatLab file, translates it to ScicosLab, and prints
    the translation onto the formatter argument. *)

let translate_expression = M_transl_to_scicoslab.translate_expression;;
let translate_script = M_transl_to_scicoslab.translate_script;;
(** Reads a string that contains a MatLab expression and
    returns its translation to ScicosLab as a string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
