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

(* $Id: umarshal.ml 5890 2013-09-10 00:20:33Z weis $ *)

(** Additional functions for module Marshal. *)

(** Reading/Writing files with marshalled values. *)
let of_to_file () =
  (fun fname ->
   let ic = Pervasives.open_in_bin fname in
   let res = Marshal.from_channel ic in
   Pervasives.close_in ic;
   res),
  (fun fname ast ->
   let oc = Pervasives.open_out_bin fname in
   Marshal.to_channel oc ast [];
   Pervasives.close_out oc)
;;

let read_write_file = of_to_file;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
