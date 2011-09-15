(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2009 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: print_ast.ml,v 1.4 2011-04-11 15:40:17 weis Exp $ *)

open Format;;

let rec print ppf = function
  | accu_args, accu_ops ->
    fprintf ppf "@[<v>args_stack =@ %a,@ ops_stack =@ %a@]"
       print_accu_args accu_args
       print_accu_ops accu_ops

and print_accu_args ppf args =
  let print_args ppf l = List.iter (fun arg -> fprintf ppf "%s;@ " arg) l in
  fprintf ppf "@[<v>%a@]" print_args args

and print_accu_ops ppf = print_accu_args ppf
;;
