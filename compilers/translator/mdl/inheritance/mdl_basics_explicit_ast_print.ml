(* Beginning of ocamlprintc generated code *)

open Mdl_basics_explicit_ast;;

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


open Ident;;

open Ident_print;;

open Mdl_basics;;

open Mdl_basics_print;;

open Mdl_block_types;;

open Mdl_block_types_print;;

open Mdl_ast;;

open Mdl_ast_print;;

open Mdl_deep_ast;;

open Mdl_deep_ast_print;;

(* Explicit version of basic types *)

let rec print_explicit_value = (fun ppf d -> print_deep_value ppf d)

and print_explicit_color = (fun ppf d -> print_deep_color ppf d)

and print_explicit_rotation = (fun ppf n -> print_natural ppf n)

and print_explicit_mirror = (fun ppf b -> Lib_print.print_bool ppf b)

and print_explicit_position = (fun ppf d -> print_deep_position ppf d)

and print_explicit_tag = (fun ppf d -> print_deep_tag ppf d)

and print_explicit_port = (fun ppf d -> print_deep_port ppf d)

and print_explicit_ports = (fun ppf d -> print_deep_ports ppf d)

and print_explicit_ports_description =
  (fun ppf d -> print_deep_ports_description ppf d)

and print_explicit_placement = (fun ppf d -> print_deep_placement ppf d)

and print_explicit_drop_shadow = (fun ppf b -> Lib_print.print_bool ppf b)

and print_explicit_show_name = (fun ppf b -> Lib_print.print_bool ppf b)

and print_explicit_sid = (fun ppf d -> print_deep_sid ppf d)
;;

let rec print_explicit_font ppf = function
  {
    explicit_font_name = f;
    explicit_font_angle = f0;
    explicit_font_size = n;
    explicit_font_weight = f1;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>explicit_font_name =@ "; print_font_name ppf f;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>explicit_font_angle =@ ";
    print_font_angle ppf f0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>explicit_font_size =@ "; print_natural ppf n;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>explicit_font_weight =@ ";
    print_font_weight ppf f1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"
;;

let rec print_explicit_block_type ppf = function
  | Explicit_block_type b ->
     Format.fprintf ppf "@[<1>(%s@ " "Explicit_block_type";
     print_block_type ppf b; Format.fprintf ppf ")@]"
  | Explicit_block_source_type b ->
     Format.fprintf ppf "@[<1>(%s@ " "Explicit_block_source_type";
     print_block_source_type ppf b; Format.fprintf ppf ")@]"
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
