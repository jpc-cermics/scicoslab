(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

type name = string;;

let print_name id = Lib_pp.print_quoted_string (String.escaped id)
;;

type path = string;;

let print_path id = Lib_pp.print_quoted_string (String.escaped id)
;;
