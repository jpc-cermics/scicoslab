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

(* $Id: m_to_nsp.ml 5339 2013-05-03 13:31:06Z weis $ *)

(** The procedures to translate Matlab code to Nsp code. *)

val print : Myformat.formatter -> Path.file_name -> unit
(** Reads a Matlab file, translates it to Msp, and prints
    the translation onto the formatter argument. *)
;;

val translate : string -> string
(** Reads a string that contains a Matlab expression and
    returns its translation to Nsp as a string. *)
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
