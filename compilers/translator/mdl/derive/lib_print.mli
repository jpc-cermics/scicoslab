(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)
(*********************************************************************)
(*                                                                   *)
(*                            OCamlderive                            *)
(*                                                                   *)
(*                   Pierre Weis, INRIA Rocquencourt                 *)
(*                                                                   *)
(* Copyright 1997, 2011                                              *)
(* Institut National de Recherche en Informatique et en Automatique. *)
(*                                                                   *)
(* This is free software, distributed under the BSD licence.         *)
(*                                                                   *)
(*********************************************************************)

(* $Id$ *)

(* Runtime library for pretty-printers generated with ocamlderive. *)

open Format_printer;;

val print_bool : bool Format_printer.printer;;
val print_quoted_string : string printer;;
val print_quoted_char : char printer;;
val print_quoted_int : int printer;;
val print_quoted_float : float printer;;

val print_List : ('a, 'a list) printer_lifter;;
val print_Array : ('a, 'a array) printer_lifter;;
val print_Option : ('a, 'a option) printer_lifter;;

val print_fun : ('a -> 'b) printer;;
val print_poly : 'a printer;;

val print_list :
  (unit, Format.formatter, unit) format ->
  ('a, 'a list) printer_lifter
;;
val print_array :
  (unit, Format.formatter, unit) format ->
  ('a, 'a array) printer_lifter
;;
val print_option :
  (unit, Format.formatter, unit) format ->
  ('a, 'a option) printer_lifter
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
