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

(* $Id: m_to_target.ml 5656 2013-07-02 11:30:09Z weis $ *)

(** The procedures to translate Simulink embedded expressions to Scicos expressions. *)

let translate_file _ppf _fname = ()
;;

let translate_string s = s
;;

let print ppf = translate_file ppf;;
(** Reads a Simulink embedded expression file, translates it to the target language, and prints
    the translation onto the formatter argument. *)

let translate s = translate_string s
;;
(** Reads a string that contains a Simulink embedded expression and
    returns its translation to the target_language as a string. *)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
