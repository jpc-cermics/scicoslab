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
