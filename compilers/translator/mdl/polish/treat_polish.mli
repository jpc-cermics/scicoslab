(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2009 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: treat_fcn.mli,v 1.1 2011-04-11 15:40:17 weis Exp $ *)

type operator = string;;

val treat_file : string -> (string list * operator list);;
val treat_string : string -> (string list * operator list);;
