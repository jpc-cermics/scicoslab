(* Beginning of ocamlprintc generated code *)

open Mdl_explicit_ast;;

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


open Mdl_interface_explicit_ast;;

open Mdl_interface_explicit_ast_print;;

open Mdl_implementation_explicit_ast;;

open Mdl_implementation_explicit_ast_print;;

let rec print_explicit_mdl_file ppf = function
  | Explicit_model e ->
     Format.fprintf ppf "@[<1>(%s@ " "Explicit_model";
     print_explicit_model ppf e; Format.fprintf ppf ")@]"
  | Explicit_library e ->
     Format.fprintf ppf "@[<1>(%s@ " "Explicit_library";
     print_explicit_model ppf e; Format.fprintf ppf ")@]"
  | Explicit_interface e ->
     Format.fprintf ppf "@[<1>(%s@ " "Explicit_interface";
     print_explicit_interface ppf e; Format.fprintf ppf ")@]"
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
