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
  ('a, Format.formatter, unit) format ->
  ('b, 'b list) printer_lifter
;;
val print_array :
  ('a, Format.formatter, unit) format ->
  ('b, 'b array) printer_lifter
;;
val print_option :
  ('a, Format.formatter, unit) format ->
  ('b, 'b option) printer_lifter
;;
