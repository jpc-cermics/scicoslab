(* Beginning of ocamlprintc generated code *)

open Mdl_interface_explicit_ast;;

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

open Mdl_ast;;

open Mdl_ast_print;;

open Mdl_deep_ast;;

open Mdl_deep_ast_print;;

open Mdl_basics_explicit_ast;;

open Mdl_basics_explicit_ast_print;;

open Mdl_configuration;;

open Mdl_configuration_print;;

(** Explicit interface definitions. *)


let rec print_explicit_block_interface_kind ppf = function
  | Ebik_primitive -> Format.fprintf ppf "Ebik_primitive"
  | Ebik_subsystem -> Format.fprintf ppf "Ebik_subsystem"
  | Ebik_s_function -> Format.fprintf ppf "Ebik_s_function"
;;

let rec print_explicit_block_interface_parameters_table =
  (fun ppf i_d_h_t ->
    Hash_table_print.print_t print_ident
     print_deep_block_interface_parameter_type ppf i_d_h_t)
;;

let rec print_explicit_block_interface ppf = function
  {
    ebi_source_block = b;
    ebi_ports_description = e;
    ebi_kind = e0;
    ebi_parameters = e1;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>ebi_source_block =@ ";
    print_block_source_block ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ebi_ports_description =@ ";
    print_explicit_ports_description ppf e; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ebi_kind =@ ";
    print_explicit_block_interface_kind ppf e0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ebi_parameters =@ ";
    print_explicit_block_interface_parameters_table ppf e1;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"
;;

let rec print_explicit_block_interface_table =
  (fun ppf e_e_h_t ->
    Hash_table_print.print_t print_explicit_block_type
     print_explicit_block_interface ppf e_e_h_t)
;;

let rec print_interface_name =
  (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_explicit_interface ppf = function
  { ei_name = i; ei_table = e; ei_version = i0; ei_source = f; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>ei_name =@ ";
    print_interface_name ppf i; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ei_table =@ ";
    print_explicit_block_interface_table ppf e; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ei_version =@ "; print_interface_version ppf i0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>ei_source =@ ";
    print_file_name ppf f; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"
;;

let rec print_explicit_interfaces =
  (fun ppf e_l -> Lib_print.print_List print_explicit_interface ppf e_l)
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
