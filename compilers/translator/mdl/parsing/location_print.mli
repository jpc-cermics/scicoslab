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

(* $Id: location.mli 4118 2011-02-17 16:49:07Z weis $ *)

val print : Format.formatter -> Location.t -> unit;;
val print_t : Location.t -> unit;;
