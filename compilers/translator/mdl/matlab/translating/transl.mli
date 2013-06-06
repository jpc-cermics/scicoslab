(***********************************************************************)
(*                                                                     *)
(*                           Matlab Parser                             *)
(*                                                                     *)
(*          J.Ph Chancelier, Enpc/Cermics                              *)
(*                                                                     *)
(*  Copyright 2012-2013,                                               *)
(*  Ecole Nationale des ponts et chaussées                             *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* Translating Matlab ast to Nsp ast *)

(* Translating a Matlab file *)
val translate_file : Format.pp_formatter -> Path.file_name -> unit;;

(* Translating a Matlab string *)
val translate_string : string -> string;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
  End:
*)
