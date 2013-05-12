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

(* $Id: genr_abs.ml 5365 2013-05-07 13:54:20Z weis $ *)

open Mdl_block_types
open Concat_list
open Instructions
open Genr_utils
open Genr_utilities
open Genr_block
;;

let mdl_block_type =
  Mdl_basics_explicit_ast.Explicit_block_type ElementaryMath
;;
let scicos_block_type =
  Genr_utilities.scicos_block_type_for mdl_block_type
;;

let genr block_id genr_info =

  let get_value = Genr_utilities.get_value_string genr_info in

  let operator = get_value "Operator" in

  match operator with
  | "Exp"  ->  
    let scicos_parameters = (Si "a", Sv "exp(0)"), [] in
    list [
      Instantiate_block (block_id, Sbt "EXPBLK_m");
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | "10^u"  ->  
    let scicos_parameters = (Si "a", Sv "10"), [] in
    list [
      Instantiate_block (block_id, Sbt "EXPBLK_m");
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | "Log"  ->  
    let scicos_parameters = (Si "a", Sv "exp(0)"), [] in
    list [
      Instantiate_block (block_id, Sbt "LOGBLK_m");
      Set_block_parameters (block_id, scicos_parameters);
    ]

  | "Log10"  ->  
    let scicos_parameters = (Si "a", Sv "10"), [] in
    list [
      Instantiate_block (block_id, Sbt "LOGBLK_m");
      Set_block_parameters (block_id, scicos_parameters);
    ]


  | "Reciprocal" ->
    list [
      Instantiate_block (block_id, Sbt "INVBLK");
    ]

  | _  ->
    let scicos_parameters = (Si "fun", Sv operator), [] in
    list [
      Instantiate_block (block_id, scicos_block_type);
      Set_block_parameters (block_id, scicos_parameters);
    ]

;;

add_translator mdl_block_type genr
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
