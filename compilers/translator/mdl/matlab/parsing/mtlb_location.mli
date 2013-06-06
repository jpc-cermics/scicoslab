(***********************************************************************)
(*                                                                     *)
(*                           ScicosLab                                 *)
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

(* $Id: location.mli 730 2013-03-20 00:30:56Z weis $ *)

type position = Lexing.position = {
  pos_fname : string;
  pos_lnum : int;
  pos_bol : int;
  pos_cnum : int;
}
;;

type t = {
  loc_beg : position;
  loc_end : position;
}
;;
(** The location of an AST node,
    beginning and ending position of its source text. *)

val init : Lexing.lexbuf -> Path.file_name -> unit;;
val mk_loc : position -> position -> t;;
val none : t;;
val print : Format.formatter -> t -> unit;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
