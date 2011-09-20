(* Beginning of ocamlprintc generated code *)

open Ident;;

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


(* $Id: ident.mli 3955 2011-02-11 16:47:37Z weis $ *)


let rec print_ident = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
