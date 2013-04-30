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

let do_file ppf fname =
  let east = Mdl_to_explicit_ast.read_mdl_file fname in
 
 Mdl_explicit_ast_print.print_explicit_mdl_file ppf east
;;

let main = Arguments.main do_file;;

main Format.std_formatter;;
