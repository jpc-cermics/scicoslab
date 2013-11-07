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

let rec get_printer lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target ->
      M_transl_to_matlab.translate_file
*)
    | Mdl_configuration.Octave
    | Mdl_configuration.Matlab ->
      M_transl_to_matlab.translate_file

    | Scicos_host ScicosLab ->
      M_transl_to_scicoslab.translate_file
    | Scicos_host Nsp ->
      M_transl_to_nsp.translate_file

    | Scicos_host Hypermath ->
      M_transl_to_hypermath.translate_file)

  | Mdl_configuration.Target_simulink lang ->
    get_printer (Target_mtlb (Scicos_host lang))
  | Mdl_configuration.Target_sime _ ->
    Say.fatal_error
      "Cannot translate a matlab file to a scicos embedded expression"
;;

let print ppf = get_printer (Configuration.get_target_language ()) ppf;;
(** Reads a MatLab file, translates it to the target language, and prints
    the translation onto the formatter argument. *)

let rec get_expression_translator lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target ->
      M_transl_to_matlab.translate_expression
*)
    | Mdl_configuration.Octave
    | Mdl_configuration.Matlab ->
      M_transl_to_matlab.translate_expression

    | Scicos_host ScicosLab ->
      M_transl_to_scicoslab.translate_expression
    | Scicos_host Nsp ->
      M_transl_to_nsp.translate_expression

    | Scicos_host Hypermath ->
      M_transl_to_hypermath.translate_expression)

  | Mdl_configuration.Target_simulink lang ->
    get_expression_translator (Target_mtlb (Scicos_host lang))
  | Mdl_configuration.Target_sime _ ->
    Say.fatal_error
      "Cannot translate a matlab expression to a scicos embedded expression"
;;

let translate_expression s =
  get_expression_translator (Configuration.get_target_language ()) s
;;
(** Reads a string that contains a MatLab expression and
    returns its translation to the target_language as a single line string. *)

let rec get_script_translator lang =
  match lang with
  | Mdl_configuration.Target_mtlb lang ->
    (match lang with
(*
    | Mdl_configuration.Mtlb_target ->
      M_transl_to_matlab.translate_script
*)
    | Mdl_configuration.Octave
    | Mdl_configuration.Matlab ->
      M_transl_to_matlab.translate_script

    | Scicos_host ScicosLab ->
      M_transl_to_scicoslab.translate_script
    | Scicos_host Nsp ->
      M_transl_to_nsp.translate_script

    | Scicos_host Hypermath ->
      M_transl_to_hypermath.translate_script)

  | Mdl_configuration.Target_simulink lang ->
    get_script_translator (Target_mtlb (Scicos_host lang))
  | Mdl_configuration.Target_sime _ ->
    Say.fatal_error "Cannot translate a matlab script to scicos or simulink scripts"
;;


let translate_script s =
  get_script_translator (Configuration.get_target_language ()) s
;;
(** Reads a string that contains a MatLab script and
    returns its translation to the target_language as a (multi-line) string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
