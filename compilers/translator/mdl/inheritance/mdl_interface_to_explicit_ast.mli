(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

val load_interfaces : unit ->
  Mdl_interface_explicit_ast.explicit_interfaces
;;

(*
val get_pervasives_interface : unit ->
  Mdl_interface_explicit_ast.explicit_interface
;;
*)

val interface_to_explicit_ast :
  Mdl_deep_ast.deep_interface ->
  Mdl_explicit_ast.explicit_mdl_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
