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

(* $Id: intercal.ml 6062 2013-09-29 20:02:17Z weis $ *)

type ('a, 'b) intercal =
  'a option * ('b * 'a option) list
;;
type ('a, 'b) t = ('a, 'b) intercal;;

let cons_alpha alpha = function
  | None, [] -> Some alpha, []
  | first_alpha_opt, (beta, None) :: parts ->
    first_alpha_opt, (beta, Some alpha) :: parts
  | _, (_, Some _) :: _
  | Some _, [] ->
    failwith "Intercal.cons_alpha: list should start with a 'b element"
;;

let cons_beta beta (first_alpha_opt, parts) =
  first_alpha_opt, (beta, None) :: parts
;;

let second (_, parts) = parts;;
let first (first_alpha_opt, _) = first_alpha_opt;;

let rev (first_alpha_opt, parts) = (first_alpha_opt, List.rev parts);;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
