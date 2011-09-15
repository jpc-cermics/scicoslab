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

(* $Id: print_ast.ml,v 1.4 2011-04-11 15:40:17 weis Exp $ *)

val pprint: Format.formatter -> Splice_ast.expression -> unit;;
val pstring_of_spliced_expression: Splice_ast.expression -> string;;
