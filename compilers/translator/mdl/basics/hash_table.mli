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

type ('a, 'b) t = ('a, 'b) Hashtbl.t;;

val bindings : ('a, 'b) t -> ('a * 'b) list;;
val values : ('a, 'b) t -> 'b list;;
val of_bindings : ('a * 'b) list -> ('a, 'b) t;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
