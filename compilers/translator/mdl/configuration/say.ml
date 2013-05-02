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

let warning s =
  prerr_endline (
    Printf.sprintf "%s warning: %s"
      (Configuration.get_software_name ()) s
  );
  flush stderr;
;;

let fatal_error s =
  prerr_endline (
    Printf.sprintf "%s: fatal error, %s"
      (Configuration.get_software_name ()) s
  );
  flush stderr;
  failwith s
;;
