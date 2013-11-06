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

let empty = None, [];;

let second (_, parts) = parts;;
let first (first_alpha_opt, _) = first_alpha_opt;;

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

let rev (first_alpha_opt, parts) = (first_alpha_opt, List.rev parts);;

let part_fold alpha_folder beta_folder accu = function
  | (beta, None) -> beta_folder accu beta
  | (beta, Some alpha) -> alpha_folder (beta_folder accu beta) alpha
;;

let fold_left alpha_folder beta_folder accu = function
  | None, parts ->
    List.fold_left (part_fold alpha_folder beta_folder) accu parts
  | Some alpha, parts ->
    List.fold_left (part_fold alpha_folder beta_folder) (alpha_folder accu alpha) parts
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
