(* Beginning of ocamlprintc generated code *)

open Name;;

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


(* $Id: name.mli 4933 2011-09-20 07:04:57Z weis $ *)


let rec print_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_path = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
