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

let simulink_block_type =
  Mdl_basics_explicit_ast.Explicit_block_source_type "Compare To Zero"
;;

let genr = Genr_compare_to_constant.genr_comparison "0";;

Genr_block.add_translator simulink_block_type genr
;;
