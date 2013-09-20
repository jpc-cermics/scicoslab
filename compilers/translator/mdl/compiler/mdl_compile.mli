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

(** From MDL interface/implementation file to compiled interface file. *)

val translate_mdl_implementation_marshaled_file :
  Path.file_name -> unit
;;
(** From MDL implementation (pre)compiled file to target language compiled
  source file. *)

val compile : Path.explicit_file_name -> unit
;;
(** From MDL file to (target language) compiled file. *)

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
