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

(* $Id: format_printer.mli,v 1.7 2011-09-19 22:39:56 weis Exp $ *)

(** Runtime library for pretty-printers generated with ocamlderive. *)

type 'a printer = Format.formatter -> 'a -> unit;;

type 'a eta_printer = 'a printer -> 'a -> unit;;

type ('a, 'b) printer_lifter = 'a printer -> 'b printer;;

type 'a t = 'a printer;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
