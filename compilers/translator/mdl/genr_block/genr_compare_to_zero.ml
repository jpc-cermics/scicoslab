(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2011 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

let genr = Genr_compare_to_constant.genr_comparison "0";;

Genr_block.add_translator (
  Mdl_basics_explicit_ast.Explicit_block_source_type "Compare To Zero") genr
;;
