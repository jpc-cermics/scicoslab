(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: m_to_scicoslab.ml 5604 2013-06-27 22:52:06Z weis $ *)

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
