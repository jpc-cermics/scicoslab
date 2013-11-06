(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013-2013 INRIA                                          *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: intercal.mli 6062 2013-09-29 20:02:17Z weis $ *)

type ('a, 'b) intercal =
  'a option * ('b * 'a option) list
;;
type ('a, 'b) t = ('a, 'b) intercal;;

val empty : ('a, 'b) intercal;;

val second : ('a, 'b) intercal -> ('b * 'a option) list;;
val first : ('a, 'b) intercal -> 'a option;;

val cons_alpha : 'a -> ('a, 'b) intercal -> ('a, 'b) intercal;;
val cons_beta : 'b -> ('a, 'b) intercal -> ('a, 'b) intercal;;

val rev : ('a, 'b) intercal -> ('a, 'b) intercal;;
val fold_left :
  ('a -> 'b -> 'a) -> ('a -> 'c -> 'a) -> 'a -> ('b, 'c) intercal -> 'a;;
(* Intercal.fold_left f a [b1; ...; bn] is f (... (f (f a b1) b2) ...) bn. *)


(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
