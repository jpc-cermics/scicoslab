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

open Mdl_interface_explicit_ast;;
open Mdl_implementation_explicit_ast;;

type explicit_mdl_file =
   | Explicit_model of explicit_model
   | Explicit_library of explicit_model
   | Explicit_interface of explicit_interface
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
