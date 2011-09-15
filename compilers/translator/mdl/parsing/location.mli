(***********************************************************************)
(*                                                                     *)
(*                        FoCaLize compiler                            *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*            Damien Doligez                                           *)
(*            François Pessaux                                         *)
(*                                                                     *)
(*                               LIP6  --  INRIA Rocquencourt          *)
(*                                                                     *)
(*  Copyright 2007, 2008 LIP6 and INRIA                                *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

type position = Lexing.position = {
  pos_fname : string; (* File name *)
  pos_lnum : int; (* Line number *)
  pos_bol : int; (* Beginning of lexem character position *)
  pos_cnum : int; (* Current lexing character position *)
}
;;

type t = {
 loc_start : position;
 loc_end : position;
}
;;
(** The location of an AST node,
    beginning and ending position of its corresponding source text. *)

val none : t;;

val symbol_rloc : unit -> t;;
