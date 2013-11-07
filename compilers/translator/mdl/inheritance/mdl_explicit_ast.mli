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

open Mdl_interface_explicit_ast;;
open Mdl_implementation_explicit_ast;;

type explicit_simulink_file =
   | Explicit_model of explicit_model
   | Explicit_library of explicit_model
   | Explicit_interface of explicit_interface
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
