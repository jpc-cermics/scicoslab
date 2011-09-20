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


(* $Id: name.mli 3955 2011-02-11 16:47:37Z weis $ *)


let rec print_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_path = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
