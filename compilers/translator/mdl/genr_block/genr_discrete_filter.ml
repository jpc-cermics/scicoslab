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

open Mdl_block_types
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type DiscreteFilter
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr = Genr_discrete_transfer_fcn.genr;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
