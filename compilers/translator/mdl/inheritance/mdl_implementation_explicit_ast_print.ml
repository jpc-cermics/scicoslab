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

let rec print_explicit_block_name = (function b -> print_block_name b);;

let rec print_explicit_block_graphical = function
  {explicit_block_name = e; explicit_block_background_color = e0;
   explicit_block_foreground_color = e1; explicit_block_mirror = e2;
   explicit_block_ports = e3; explicit_block_ports_description = e4;
   explicit_block_position = e5; explicit_block_rotation = e6;
   explicit_block_show_name = e7; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_block_name =@ ";
    print_explicit_block_name e; printf ";@]@ ";
    printf "@[<1>explicit_block_background_color =@ ";
    print_explicit_color e0; printf ";@]@ ";
    printf "@[<1>explicit_block_foreground_color =@ ";
    print_explicit_color e1; printf ";@]@ ";
    printf "@[<1>explicit_block_mirror =@ "; print_explicit_mirror e2;
    printf ";@]@ "; printf "@[<1>explicit_block_ports =@ ";
    print_explicit_ports e3; printf ";@]@ ";
    printf "@[<1>explicit_block_ports_description =@ ";
    print_explicit_ports_description e4; printf ";@]@ ";
    printf "@[<1>explicit_block_position =@ "; print_explicit_position e5;
    printf ";@]@ "; printf "@[<1>explicit_block_rotation =@ ";
    print_explicit_rotation e6; printf ";@]@ ";
    printf "@[<1>explicit_block_show_name =@ "; print_explicit_show_name e7;
    printf ";@]@ "; printf "@,}@]";;

let rec print_explicit_block_optional_graphical = function
  {explicit_block_drop_shadow = o_e; explicit_block_font = e;
   explicit_block_name_placement = o_e0; explicit_block_sid = o_e1;
   explicit_block_tag = o_e2; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_block_drop_shadow =@ ";
    print_option (print_explicit_drop_shadow) o_e; printf ";@]@ ";
    printf "@[<1>explicit_block_font =@ "; print_explicit_font e;
    printf ";@]@ "; printf "@[<1>explicit_block_name_placement =@ ";
    print_option (print_explicit_placement) o_e0; printf ";@]@ ";
    printf "@[<1>explicit_block_sid =@ ";
    print_option (print_explicit_sid) o_e1; printf ";@]@ ";
    printf "@[<1>explicit_block_tag =@ ";
    print_option (print_explicit_tag) o_e2; printf ";@]@ "; printf "@,}@]";;

let rec print_explicit_binding_table =
  (function i_e -> print_ident_binding_table (print_explicit_value) i_e);;

let rec print_explicit_block_bindings = function
  {explicit_block_parameters = e; explicit_block_specific_binding_table = e0;
   explicit_block_graphical = e1; explicit_block_optional_graphical = e2; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_block_parameters =@ ";
    print_explicit_binding_table e; printf ";@]@ ";
    printf "@[<1>explicit_block_specific_binding_table =@ ";
    print_explicit_binding_table e0; printf ";@]@ ";
    printf "@[<1>explicit_block_graphical =@ ";
    print_explicit_block_graphical e1; printf ";@]@ ";
    printf "@[<1>explicit_block_optional_graphical =@ ";
    print_explicit_block_optional_graphical e2; printf ";@]@ ";
    printf "@,}@]";;

(** {6 Blocks and systems} *)
let rec print_explicit_block = function
  | Explicit_block_reference e ->
     printf "@[<1>(%s@ " "Explicit_block_reference";
     print_explicit_block_reference e; printf ")@]"
  | Explicit_block_regular e ->
     printf "@[<1>(%s@ " "Explicit_block_regular";
     print_explicit_block_regular e; printf ")@]"

and print_explicit_block_reference = function
  {explicit_block_ref_name = b; explicit_block_ref_sid = o_e;
   explicit_block_ref_type = e; explicit_block_ref_source_block = b0;
   explicit_block_ref_body = e0; explicit_block_ref_known = b1; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_block_ref_name =@ ";
    print_block_name b; printf ";@]@ ";
    printf "@[<1>explicit_block_ref_sid =@ ";
    print_option (print_explicit_sid) o_e; printf ";@]@ ";
    printf "@[<1>explicit_block_ref_type =@ "; print_explicit_block_type e;
    printf ";@]@ "; printf "@[<1>explicit_block_ref_source_block =@ ";
    print_block_source_block b0; printf ";@]@ ";
    printf "@[<1>explicit_block_ref_body =@ "; print_explicit_block_body e0;
    printf ";@]@ "; printf "@[<1>explicit_block_ref_known =@ ";
    print_bool b1; printf ";@]@ "; printf "@,}@]"

and print_explicit_block_regular = function
  {explicit_block_reg_name = b; explicit_block_reg_sid = o_e;
   explicit_block_reg_type = e; explicit_block_reg_body = e0;
   explicit_block_reg_known = b0; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_block_reg_name =@ ";
    print_block_name b; printf ";@]@ ";
    printf "@[<1>explicit_block_reg_sid =@ ";
    print_option (print_explicit_sid) o_e; printf ";@]@ ";
    printf "@[<1>explicit_block_reg_type =@ "; print_explicit_block_type e;
    printf ";@]@ "; printf "@[<1>explicit_block_reg_body =@ ";
    print_explicit_block_body e0; printf ";@]@ ";
    printf "@[<1>explicit_block_reg_known =@ "; print_bool b0;
    printf ";@]@ "; printf "@,}@]"

and print_explicit_block_body = function
  {explicit_block_bindings = e; explicit_block_array = o_e;
   explicit_block_system = o_e0; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_block_bindings =@ ";
    print_explicit_block_bindings e; printf ";@]@ ";
    printf "@[<1>explicit_block_array =@ ";
    print_option (print_explicit_array) o_e; printf ";@]@ ";
    printf "@[<1>explicit_block_system =@ ";
    print_option (print_explicit_system) o_e0; printf ";@]@ "; printf "@,}@]"

and print_explicit_system = function
  {explicit_system_name = s; explicit_system_location = d;
   explicit_system_bindings = e; explicit_system_blocks = e0;
   explicit_system_lines = e1; explicit_system_annotations = e2; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_system_name =@ ";
    print_system_name s; printf ";@]@ ";
    printf "@[<1>explicit_system_location =@ "; print_deep_location d;
    printf ";@]@ "; printf "@[<1>explicit_system_bindings =@ ";
    print_explicit_binding_table e; printf ";@]@ ";
    printf "@[<1>explicit_system_blocks =@ "; print_explicit_blocks e0;
    printf ";@]@ "; printf "@[<1>explicit_system_lines =@ ";
    print_explicit_lines e1; printf ";@]@ ";
    printf "@[<1>explicit_system_annotations =@ ";
    print_explicit_annotations e2; printf ";@]@ "; printf "@,}@]"

and print_explicit_array = (function d -> print_deep_array_description d)

and print_explicit_blocks =
  (function l_e -> print_list (print_explicit_block) l_e)

and print_explicit_lines =
  (function l_e -> print_list (print_explicit_line) l_e)

and print_explicit_annotations =
  (function l_e -> print_list (print_explicit_annotation) l_e)

and print_explicit_line_body = function
  {explicit_line_font = e; explicit_line_source = c;
   explicit_line_destination = o_c; explicit_line_branches = l_d;
   explicit_line_name = o_l; explicit_line_labels = o_l0;
   explicit_line_points = o_d; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_line_font =@ ";
    print_explicit_font e; printf ";@]@ ";
    printf "@[<1>explicit_line_source =@ "; print_connector c;
    printf ";@]@ "; printf "@[<1>explicit_line_destination =@ ";
    print_option (print_connector) o_c; printf ";@]@ ";
    printf "@[<1>explicit_line_branches =@ ";
    print_list (print_deep_branch) l_d; printf ";@]@ ";
    printf "@[<1>explicit_line_name =@ "; print_option (print_line_name) o_l;
    printf ";@]@ "; printf "@[<1>explicit_line_labels =@ ";
    print_option (print_labels) o_l0; printf ";@]@ ";
    printf "@[<1>explicit_line_points =@ ";
    print_option (print_deep_points) o_d; printf ";@]@ "; printf "@,}@]"

and print_explicit_line = function
  | Explicit_line_connection e ->
     printf "@[<1>(%s@ " "Explicit_line_connection";
     print_explicit_line_body e; printf ")@]"
  | Explicit_line_directed e ->
     printf "@[<1>(%s@ " "Explicit_line_directed";
     print_explicit_line_body e; printf ")@]"

and print_explicit_annotation = function
  {explicit_annotation_name = a; explicit_annotation_position = d;
   explicit_annotation_font = e; explicit_annotation_graphical = d0;
   explicit_annotation_defaults = e0; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_annotation_name =@ ";
    print_annotation_name a; printf ";@]@ ";
    printf "@[<1>explicit_annotation_position =@ ";
    print_deep_annotation_position d; printf ";@]@ ";
    printf "@[<1>explicit_annotation_font =@ "; print_explicit_font e;
    printf ";@]@ "; printf "@[<1>explicit_annotation_graphical =@ ";
    print_deep_font_and_colors d0; printf ";@]@ ";
    printf "@[<1>explicit_annotation_defaults =@ ";
    print_explicit_annotation_defaults e0; printf ";@]@ "; printf "@,}@]"

and print_explicit_annotation_defaults =
  (function l_e -> print_list (print_explicit_annotation_default) l_e)

and print_explicit_annotation_default =
  (function d -> print_deep_annotation_default d);;

(** {6 The model definition} *)
let rec print_explicit_model = function
  {explicit_model_body = e; explicit_matdata = m; explicit_stateflow = s; } ->
    printf "@[<1>{"; printf "@[<1>explicit_model_body =@ ";
    print_explicit_model_body e; printf ";@]@ ";
    printf "@[<1>explicit_matdata =@ "; print_matdata_records m;
    printf ";@]@ "; printf "@[<1>explicit_stateflow =@ ";
    print_stateflow_section_items s; printf ";@]@ "; printf "@,}@]"

and print_explicit_model_body = function
  {explicit_model_name = m; explicit_model_configuration = e;
   explicit_model_workspace = e0; explicit_model_system = e1; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_model_name =@ ";
    print_model_name m; printf ";@]@ ";
    printf "@[<1>explicit_model_configuration =@ ";
    print_explicit_model_configuration e; printf ";@]@ ";
    printf "@[<1>explicit_model_workspace =@ ";
    print_explicit_model_workspace e0; printf ";@]@ ";
    printf "@[<1>explicit_model_system =@ "; print_explicit_system e1;
    printf ";@]@ "; printf "@,}@]"

and print_explicit_model_workspace =
  (function l_d -> print_list (print_deep_model_workspace_item) l_d)

and print_explicit_model_configuration = function
  {explicit_graphical_parameters = l_g;
   explicit_configuration_bindings = h_t_i_d; explicit_vendor_bindings = v;
   explicit_active_configuration = d; explicit_configurations = d0;
   explicit_configuration_id = m; 
  } ->
    printf "@[<1>{"; printf "@[<1>explicit_graphical_parameters =@ ";
    print_list (print_graphical_interface_item) l_g; printf ";@]@ ";
    printf "@[<1>explicit_configuration_bindings =@ ";
    Hash_table_print.print_t (print_ident) (print_deep_value) h_t_i_d;
    printf ";@]@ "; printf "@[<1>explicit_vendor_bindings =@ ";
    print_vendor_bindings v; printf ";@]@ ";
    printf "@[<1>explicit_active_configuration =@ ";
    print_deep_model_configuration d; printf ";@]@ ";
    printf "@[<1>explicit_configurations =@ ";
    print_deep_model_configurations d0; printf ";@]@ ";
    printf "@[<1>explicit_configuration_id =@ ";
    print_model_configuration_id m; printf ";@]@ "; printf "@,}@]";;

(* End of Camlpp generated code *)
