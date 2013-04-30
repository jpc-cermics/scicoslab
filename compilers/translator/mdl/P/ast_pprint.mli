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

(* $Id: ast_pprint.mli 4906 2011-09-16 16:01:33Z weis $ *)

val pprint_expression : Format.formatter -> Ast.expression -> unit
;;
val pprint_command : Format.formatter -> Ast.command -> unit
;;
