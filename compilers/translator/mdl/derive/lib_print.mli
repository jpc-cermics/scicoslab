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

(* $Id: lib_print.ml,v 1.14 2011-09-19 22:39:56 weis Exp $ *)

(* Runtime library for pretty-printers generated with ocamlderive.*)

val print_quoted_string : Format.formatter -> string -> unit
;;

val print_quoted_char : Format.formatter -> char -> unit
;;

val print_quoted_int : Format.formatter -> int -> unit
;;

val print_quoted_float : Format.formatter -> float -> unit
;;

val print_List :
  (Format.formatter -> 'a -> unit) -> Format.formatter -> 'a list -> unit
;;

val print_Array :
  (Format.formatter -> 'a -> unit) -> Format.formatter -> 'a array -> unit
;;

val print_Option :
  (Format.formatter -> 'a -> unit) -> Format.formatter -> 'a option -> unit
;;

val print_list :
  (unit, Format.formatter, unit) format ->
  (Format.formatter -> 'a -> unit) -> Format.formatter -> 'a list -> unit
;;

val print_array :
  (unit, Format.formatter, unit) format ->
  (Format.formatter -> 'a -> unit) -> Format.formatter -> 'a array -> unit
;;

val print_option :
  (unit, Format.formatter, unit) format ->
  (Format.formatter -> 'a -> unit) -> Format.formatter -> 'a option -> unit
;;

val print_bool : Format.formatter -> bool -> unit
;;

val print_poly : Format.formatter -> 'a -> unit
;;

val print_fun : Format.formatter -> 'a -> unit
;;
