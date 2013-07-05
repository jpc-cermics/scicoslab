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

(* $Id$ *)

(** The procedures to translate Matlab code to Nsp code. *)

val print : Format.formatter -> Path.file_name -> unit
(** Reads a Matlab file, translates it to Msp, and prints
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
