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

(** The set of instructions to generate Scicos schemes for Scicoslab. *)

module Code_to_this_host_language =
  Code_to_host.Make (Scicoslab_specific_transl.Specific_transl)
;;

let print_translated_file = Code_to_this_host_language.print_translated_file
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
