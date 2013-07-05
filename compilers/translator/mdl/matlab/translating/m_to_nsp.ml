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

let print = M_transl_to_nsp.translate_file;;
(** Reads a Matlab file, translates it to Nsp, then prints
    the translation onto the formatter argument. *)

let translate_expression = M_transl_to_nsp.translate_expression;;
let translate_script = M_transl_to_nsp.translate_script;;
(** Reads a string that contains a Matlab expression,
    then returns its translation to Nsp as a string. *)

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
