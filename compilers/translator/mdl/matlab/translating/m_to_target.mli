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

(** The procedures to translate MatLab code to Scicoslab code. *)

val print : Format.formatter -> Path.file_name -> unit
(** Reads a MatLab file, translates it to the target language and prints
    the translation onto the formatter argument. *)
;;

val translate : string -> string
(** Reads a string that contains a MatLab expression and
    returns its translation to the target language as a string. *)
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
