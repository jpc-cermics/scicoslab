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

(* $Id: mdl_split.ml 4522 2011-04-04 22:18:07Z weis $ *)

(* From explicit syntax with Simulink-style lines to
   splitting blocks with Scicos-style lines. *)

val split_block_type : Mdl_basics_explicit_ast.explicit_block_type
;;

(*val split_error : string -> 'a
val split_block_type : Mdl_basics_explicit_ast.explicit_block_type
val dummy_explicit_font : Mdl_basics_explicit_ast.explicit_font
val get_split :
  int ->
  Mdl_ast.natural ->
  int * string * Mdl_implementation_explicit_ast.explicit_block
;;

val flatten_line_connection :
  'a ->
  'b -> 'c -> Mdl_implementation_explicit_ast.explicit_line -> 'a * 'b * 'c
val make_connector :
  Mdl_ast.block_name -> Mdl_ast.natural -> Mdl_ast.connector
val flatten_line_directed :
  int ->
  Mdl_implementation_explicit_ast.explicit_line list ->
  Mdl_implementation_explicit_ast.explicit_block list ->
  Mdl_implementation_explicit_ast.explicit_line ->
  int * Mdl_implementation_explicit_ast.explicit_line list *
  Mdl_implementation_explicit_ast.explicit_block list
val flatten_branches_directed :
  int ->
  Mdl_implementation_explicit_ast.explicit_line list ->
  Mdl_implementation_explicit_ast.explicit_block list ->
  Mdl_ast.block_name ->
  Mdl_deep_ast.deep_branch list ->
  int * Mdl_implementation_explicit_ast.explicit_line list *
  Mdl_implementation_explicit_ast.explicit_block list
val split_lines :
  Mdl_implementation_explicit_ast.explicit_line list ->
  Mdl_implementation_explicit_ast.explicit_block list ->
  Mdl_implementation_explicit_ast.explicit_line list *
  Mdl_implementation_explicit_ast.explicit_block list
val rm_branches :
  Mdl_implementation_explicit_ast.explicit_line list ->
  Mdl_implementation_explicit_ast.explicit_block list ->
  Mdl_implementation_explicit_ast.explicit_line list *
  Mdl_implementation_explicit_ast.explicit_block list

val split_explicit_system :
  Mdl_implementation_explicit_ast.explicit_system ->
  Mdl_implementation_explicit_ast.explicit_system
;;

val split_model_body :
  Mdl_implementation_explicit_ast.explicit_model_body ->
  Mdl_implementation_explicit_ast.explicit_model_body
;;
*)

val split_model :
  Mdl_implementation_explicit_ast.explicit_model ->
  Mdl_implementation_explicit_ast.explicit_model
;;
