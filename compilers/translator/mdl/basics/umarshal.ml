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

(** Additional functions for module Marshal. *)

(** Reading/Writing files with marshalled values. *)
let of_to_file () =
  (fun fname ->
   let ic = Path.open_in_bin fname in
   try
     let res = Marshal.from_channel ic in
     Pervasives.close_in ic;
     res
   with
   | x ->
     Pervasives.close_in ic;
     raise x),
  (fun fname ast ->
   let oc = Path.open_out_bin fname in
   try
     Marshal.to_channel oc ast [];
     Pervasives.close_out oc
   with
   | x ->
     Pervasives.close_out oc;
     Path.remove fname;
     raise x)
;;

let read_write_file = of_to_file;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
