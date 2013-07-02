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

let print _ppf =
  M_transl_to_scicoslab.translate_file Myformat.std_formatter;;
(** Reads a MatLab file, translates it to ScicosLab, and prints
    the translation onto the formatter argument. *)

let translate = M_transl_to_scicoslab.translate_string;;
(** Reads a string that contains a MatLab expression and
    returns its translation to ScicosLab as a string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
