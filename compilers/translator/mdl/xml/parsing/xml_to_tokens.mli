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

(* $Id: xml_to_tokens.mli 6001 2013-09-20 14:24:36Z cfranchi $ *)

val read_file : Path.explicit_file_name -> unit -> Xml_parser.token;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
