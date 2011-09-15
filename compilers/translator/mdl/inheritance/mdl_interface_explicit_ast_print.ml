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
open Mdl_basics_explicit_ast_print;;
open Mdl_configuration;;
open Configuration;;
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

open Mdl_ast;;

open Mdl_deep_ast;;

open Mdl_basics_explicit_ast;;

open Mdl_configuration;;

(** Explicit interface definitions. *)
let rec print_explicit_block_interface_kind = function
  | Ebik_primitive -> printf "Ebik_primitive"
  | Ebik_subsystem -> printf "Ebik_subsystem"
  | Ebik_s_function -> printf "Ebik_s_function";;

let rec print_explicit_block_interface_parameters_table =
  (function h_t_i_d ->
    Hash_table_print.print_t (print_ident)
     (print_deep_block_interface_parameter_type) h_t_i_d);;

let rec print_explicit_block_interface = function
  {ebi_source_block = b; ebi_ports_description = e; ebi_kind = e0;
   ebi_parameters = e1; 
  } ->
    printf "@[<1>{"; printf "@[<1>ebi_source_block =@ ";
    print_block_source_block b; printf ";@]@ ";
    printf "@[<1>ebi_ports_description =@ ";
    print_explicit_ports_description e; printf ";@]@ ";
    printf "@[<1>ebi_kind =@ "; print_explicit_block_interface_kind e0;
    printf ";@]@ "; printf "@[<1>ebi_parameters =@ ";
    print_explicit_block_interface_parameters_table e1; printf ";@]@ ";
    printf "@,}@]";;

let rec print_explicit_block_interface_table =
  (function h_t_e_e ->
    Hash_table_print.print_t (print_explicit_block_type)
     (print_explicit_block_interface) h_t_e_e);;

let rec print_interface_name = (function s -> print_quoted_string s);;

let rec print_explicit_interface = function
  {ei_name = i; ei_table = e; ei_version = i0; ei_source = f; } ->
    printf "@[<1>{"; printf "@[<1>ei_name =@ "; print_interface_name i;
    printf ";@]@ "; printf "@[<1>ei_table =@ ";
    print_explicit_block_interface_table e; printf ";@]@ ";
    printf "@[<1>ei_version =@ "; print_interface_version i0; printf ";@]@ ";
    printf "@[<1>ei_source =@ "; print_file_name f; printf ";@]@ ";
    printf "@,}@]";;

let rec print_explicit_interfaces =
  (function l_e -> print_list (print_explicit_interface) l_e);;

(* End of Camlpp generated code *)
