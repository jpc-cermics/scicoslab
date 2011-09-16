(***********************************************************************)
(*                                                                     *)
(*                        FoCaLize compiler                            *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                                         INRIA Rocquencourt          *)
(*                                                                     *)
(*  Copyright 2007, 2011 INRIA                                         *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

val print : Format.formatter -> Location.t -> unit;;
val print_t : Location.t -> unit;;
