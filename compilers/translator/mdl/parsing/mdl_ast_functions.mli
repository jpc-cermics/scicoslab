(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: mdl_parser.mly 6019 2013-09-24 15:38:10Z cfranchi $ *)

val mk_binding : Ident.ident -> 'a -> 'a Binding.ident_binding;;

val port_ident : string;;

val port_number_ident : string;;

val treat_as_atomic_unit_ident : string;;

val dimension_ident : string;;

val mk_port_binding : Mdl_ast.model_value -> Mdl_ast.model_value Binding.ident_binding;;

val mk_port_number_binding : Mdl_ast.model_value -> Mdl_ast.model_value Binding.ident_binding;;

val mk_treat_as_atomic_unit_binding : Mdl_ast.model_value -> Mdl_ast.model_value Binding.ident_binding;;

val mk_dimension_binding : Mdl_ast.model_value -> Mdl_ast.model_value Binding.ident_binding;;

val make_block_interface_parameter :
  Ident.ident -> 'a -> 'a Binding.ident_binding;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
