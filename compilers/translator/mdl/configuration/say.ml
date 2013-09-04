(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010-2013 INRIA                                          *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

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
