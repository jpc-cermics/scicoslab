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

(* From parse tree to deep syntax:
   - we perform various validity checks on the tree obtained from the parser,
   - we build explicit record representations of data instead of simple
     values with associated so-called property lists.
*)

val deep_font : Mdl_basics.font -> Mdl_deep_ast.deep_font
;;

val default_deep_ports_description :
  Mdl_basics.natural -> Mdl_basics.natural ->
  Mdl_deep_ast.deep_ports_description
;;

val mdl_file_to_deep_ast : Mdl_ast.mdl_file -> Mdl_deep_ast.deep_mdl_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
