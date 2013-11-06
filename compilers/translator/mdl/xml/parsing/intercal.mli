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

val cons_alpha : 'a -> ('a, 'b) intercal -> ('a, 'b) intercal;;
val cons_beta : 'b -> ('a, 'b) intercal -> ('a, 'b) intercal;;
val second : ('a, 'b) intercal -> ('b * 'a option) list;;
val first : ('a, 'b) intercal -> 'a option;;
val rev : ('a, 'b) intercal -> ('a, 'b) intercal;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
