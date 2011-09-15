open Mdl_basics;;
open Mdl_basics_print;;
open Mdl_block_types;;
open Mdl_ast;;
open Mdl_block_types_print;;
open Mdl_ast_print;;
open Mdl_deep_ast;;
open Mdl_deep_ast_print;;
open Mdl_basics_explicit_ast;;
open Mdl_interface_explicit_ast;;
open Mdl_implementation_explicit_ast;;
open Mdl_explicit_ast;;
(* Camlpp generated file *)

open Lib_pp;;
open Format;;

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

open Mdl_basics;;

open Mdl_block_types;;

open Mdl_ast;;

open Mdl_deep_ast;;

(* Explicit version of basic types *)
let rec print_explicit_value = (function d -> print_deep_value d)

and print_explicit_color = (function d -> print_deep_color d)

and print_explicit_rotation = (function n -> print_natural n)

and print_explicit_mirror = (function b -> print_bool b)

and print_explicit_position = (function d -> print_deep_position d)

and print_explicit_tag = (function d -> print_deep_tag d)

and print_explicit_port = (function d -> print_deep_port d)

and print_explicit_ports = (function d -> print_deep_ports d)

and print_explicit_ports_description =
  (function d -> print_deep_ports_description d)

and print_explicit_placement = (function d -> print_deep_placement d)

and print_explicit_drop_shadow = (function b -> print_bool b)

and print_explicit_show_name = (function b -> print_bool b)

and print_explicit_sid = (function d -> print_deep_sid d);;

let rec print_explicit_font = function
  {explicit_font_name = f; explicit_font_angle = f0; explicit_font_size = n;
   explicit_font_weight = f1; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_font_name =@ "; print_font_name f;
    printf ";@]@ "; printf "@[<1>explicit_font_angle =@ ";
    print_font_angle f0; printf ";@]@ ";
    printf "@[<1>explicit_font_size =@ "; print_natural n; printf ";@]@ ";
    printf "@[<1>explicit_font_weight =@ "; print_font_weight f1;
    printf ";@]@ "; printf "@,}@]";;

let rec print_explicit_block_type = function
  | Explicit_block_type b ->
     printf "@[<1>(%s@ " "Explicit_block_type"; print_block_type b;
     printf ")@]"
  | Explicit_block_source_type b ->
     printf "@[<1>(%s@ " "Explicit_block_source_type";
     print_block_source_type b; printf ")@]";;

(* End of Camlpp generated code *)
