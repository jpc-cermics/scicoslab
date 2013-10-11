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

type message = string
;;

let debug s =
  if Configuration.get_debug () then
  prerr_endline (
    Printf.sprintf "%s debug: %s"
      (Configuration.get_software_name ()) s
  )
;;

let warning s =
  if Configuration.get_warnings () then
  prerr_endline (
    Printf.sprintf "%s warning: %s"
      (Configuration.get_software_name ()) s
  )
;;

let fatal_error s =
  raise (Configuration.Error (Configuration.Fatal_error s))
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
