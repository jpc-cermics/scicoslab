(* Beginning of ocamlprintc generated code *)

open Basics/mdl_basics;;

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


(* $Id$ *)


open Ident;;

open Ident_print;;

(* In fact natural should be private, to ensure
  that a natural is indeed positive. *)

let rec print_natural = (fun ppf i -> Lib_print.print_quoted_int ppf i)
;;

let rec print_file_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)

and print_dir_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)

and print_explicit_file_name =
  (fun ppf s -> Lib_print.print_quoted_string ppf s)

and print_suffix = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_ident_binding pp_a ppf = function
  { bound_ident = i; bound_value = a; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>bound_ident =@ ";
    print_ident ppf i; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>bound_value =@ "; pp_a ppf a;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_ident_bindings pp_a =
  (fun ppf a_i_l ->
    Lib_print.print_List (print_ident_binding pp_a) ppf a_i_l)

and print_ident_binding_table pp_a =
  (fun ppf i_a_i_h_t ->
    Hash_table_print.print_t print_ident (print_ident_binding pp_a) ppf
     i_a_i_h_t)
;;

let rec print_font ppf = function
  { font_name = f; font_angle = s; font_size = n; font_weight = s0; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>font_name =@ ";
    print_font_name ppf f; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>font_angle =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>font_size =@ "; print_natural ppf n;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>font_weight =@ ";
    Lib_print.print_quoted_string ppf s0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_font_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
