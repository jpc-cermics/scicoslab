(***********************************************************************)
(*                                                                     *)
(*                           Objective Caml                            *)
(*                                                                     *)
(*            Pierre Weis, projet Cristal, INRIA Rocquencourt          *)
(*                                                                     *)
(*  Copyright 1999 Institut National de Recherche en Informatique et   *)
(*  en Automatique.  Distributed only by permission.                   *)
(*                                                                     *)
(***********************************************************************)

(* Runtime library for pretty-printers generated with camlpp.*)

val print_bool : Format.formatter -> bool -> unit;;
val print_quoted_string : Format.formatter -> string -> unit;;
val print_quoted_char : Format.formatter -> char -> unit;;
val print_quoted_int : Format.formatter ->    int -> unit;;
val print_quoted_float : Format.formatter -> float -> unit;;
val print_poly : Format.formatter -> 'a -> unit;;

val print_list :
  (Format.formatter -> 'a -> unit) ->
  Format.formatter -> 'a list -> unit
;;
val print_array :
  (Format.formatter -> 'a -> unit) ->
  Format.formatter -> 'a array -> unit
;;
val print_option :
  (Format.formatter -> 'a -> unit) ->
  Format.formatter -> 'a option -> unit
;;
