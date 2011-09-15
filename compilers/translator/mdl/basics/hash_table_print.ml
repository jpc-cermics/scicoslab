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

(* $Id: hash_table.mli 4271 2011-03-10 17:13:21Z weis $ *)

open Format;;

let print pa pb ppf t =

  let print_binding ppf (k, v) =
    fprintf ppf "@ @[<2>%a =>@ %a@]"
      pa k pb v in

  fprintf ppf "@[<hv 3>{| @[<hv 0>";

  let rec pl ppf = function
    | [] -> fprintf ppf "@]@;<0 -3>|}@]"
    | x :: xs -> fprintf ppf "%a ;%a" print_binding x pl xs in

  pl ppf (Hash_table.bindings t)
;;

let print_t pa pb = print (fun _ -> pa) (fun _ -> pb) std_formatter
;;
