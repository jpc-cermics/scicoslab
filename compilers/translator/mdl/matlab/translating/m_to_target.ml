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

open Mdl_configuration;;

let print ppf =
  match Configuration.get_target_language () with
  | Mdl_configuration.ScicosLab ->
    M_transl_to_scicoslab.translate_file ppf
  | Mdl_configuration.Nsp ->
    M_transl_to_nsp.translate_file ppf
  | Mdl_configuration.Octave
  | Mdl_configuration.Mtlb
  | Mdl_configuration.Matlab ->
    M_transl_to_matlab.translate_file ppf
  | Mdl_configuration.Hypermath ->
    M_transl_to_hypermath.translate_file ppf
  | Mdl_configuration.E_scicos | Mdl_configuration.E_simulink ->
    Say.fatal_error "Cannot translate a matlab file to scicos or simulink expressions"
;;
(** Reads a MatLab file, translates it to the target language, and prints
    the translation onto the formatter argument. *)

let translate_expression s =
  match Configuration.get_target_language () with
  | ScicosLab -> M_transl_to_scicoslab.translate_expression s
  | Nsp -> M_transl_to_nsp.translate_expression s
  | Octave | Matlab | Mtlb -> M_transl_to_matlab.translate_expression s
  | Hypermath -> M_transl_to_hypermath.translate_expression s
  | Mdl_configuration.E_scicos | Mdl_configuration.E_simulink ->
    Say.fatal_error "Cannot translate a matlab expression to scicos or simulink expressions"
;;
(** Reads a string that contains a MatLab expression and
    returns its translation to the target_language as a single line string. *)

let translate_script s =
  match Configuration.get_target_language () with
  | ScicosLab -> M_transl_to_scicoslab.translate_script s
  | Nsp -> M_transl_to_nsp.translate_script s
  | Octave | Matlab | Mdl_configuration.Mtlb -> M_transl_to_matlab.translate_script s
  | Hypermath -> M_transl_to_hypermath.translate_script s
  | Mdl_configuration.E_scicos | Mdl_configuration.E_simulink ->
    Say.fatal_error "Cannot translate a matlab string to scicos or simulink scripts"
;;
(** Reads a string that contains a MatLab expression and
    returns its translation to the target_language as a (multi-line) string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
