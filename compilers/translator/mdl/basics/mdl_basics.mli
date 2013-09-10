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

(* $Id$ *)

(* In fact natural should be private, to ensure
   that a natural is indeed positive. *)
type natural = int
;;

type font = {
  font_name : font_name;
  font_angle : string;
  font_size : natural;
  font_weight : string;
}

and font_name = string
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
