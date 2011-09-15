open Hash_table;;
open Mdl_basics_print;;
open Mdl_block_types;;
open Mdl_ast;;
open Mdl_block_types_print;;
open Mdl_ast_print;;
open Mdl_deep_ast;;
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
(** From parse tree to deep syntax:
   - we perform various validity checks on the tree obtained from the parser,
   - we build explicit record representations of data instead of simple
     values with associated so-called property lists.
*)
open Ident;;

open Name;;

open Mdl_basics;;

open Mdl_block_types;;

open Mdl_ast;;

(** {3 Deep values} *)
let rec print_component_name = (function s -> print_quoted_string s);;

let rec print_deep_binding =
  (function i_d -> print_ident_binding (print_deep_value) i_d)

and print_deep_value = function
  | Deep_bool b ->
     printf "@[<1>(%s@ " "Deep_bool"; print_bool b; printf ")@]"
  | Deep_float s ->
     printf "@[<1>(%s@ " "Deep_float"; print_quoted_string s; printf ")@]"
  | Deep_int s ->
     printf "@[<1>(%s@ " "Deep_int"; print_quoted_string s; printf ")@]"
  | Deep_string s ->
     printf "@[<1>(%s@ " "Deep_string"; print_quoted_string s; printf ")@]"
  | Deep_ident i ->
     printf "@[<1>(%s@ " "Deep_ident"; print_ident i; printf ")@]"
  | Deep_bindings d ->
     printf "@[<1>(%s@ " "Deep_bindings"; print_deep_bindings d; printf ")@]"
  | Deep_vector d ->
     printf "@[<1>(%s@ " "Deep_vector"; print_deep_values d; printf ")@]"
  | Deep_array d ->
     printf "@[<1>(%s@ " "Deep_array"; print_deep_values d; printf ")@]"

and print_deep_bindings =
  (function l_d -> print_list (print_deep_binding) l_d)

and print_deep_values = (function l_d -> print_list (print_deep_value) l_d);;

let rec print_deep_color = function
  | Deep_red -> printf "Deep_red" | Deep_green -> printf "Deep_green"
  | Deep_blue -> printf "Deep_blue" | Deep_cyan -> printf "Deep_cyan"
  | Deep_magenta -> printf "Deep_magenta"
  | Deep_yellow -> printf "Deep_yellow" | Deep_white -> printf "Deep_white"
  | Deep_black -> printf "Deep_black" | Deep_grey -> printf "Deep_grey"
  | Deep_orange -> printf "Deep_orange"
  | Deep_lightred -> printf "Deep_lightred"
  | Deep_lightgreen -> printf "Deep_lightgreen"
  | Deep_lightblue -> printf "Deep_lightblue"
  | Deep_lightgrey -> printf "Deep_lightgrey"
  | Deep_darkred -> printf "Deep_darkred"
  | Deep_darkgreen -> printf "Deep_darkgreen"
  | Deep_darkblue -> printf "Deep_darkblue"
  | Deep_darkgrey -> printf "Deep_darkgrey"
  | Deep_rgb r ->
     printf "@[<1>(%s@ " "Deep_rgb"; print_rgb_color r; printf ")@]"

and print_rgb_color = function
  {red = f; green = f0; blue = f1; } ->
    printf "@[<1>{"; printf "@[<1>red =@ "; print_quoted_float f;
    printf ";@]@ "; printf "@[<1>green =@ "; print_quoted_float f0;
    printf ";@]@ "; printf "@[<1>blue =@ "; print_quoted_float f1;
    printf ";@]@ "; printf "@,}@]";;

let rec print_deep_position = function
  {xmin = n; ymin = n0; xmax = n1; ymax = n2; } ->
    printf "@[<1>{"; printf "@[<1>xmin =@ "; print_natural n; printf ";@]@ ";
    printf "@[<1>ymin =@ "; print_natural n0; printf ";@]@ ";
    printf "@[<1>xmax =@ "; print_natural n1; printf ";@]@ ";
    printf "@[<1>ymax =@ "; print_natural n2; printf ";@]@ "; printf "@,}@]"

and print_deep_font = function
  {deep_font_name = o_f; deep_font_angle = o_f0; deep_font_size = o_n;
   deep_font_weight = o_f1; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_font_name =@ ";
    print_option (print_font_name) o_f; printf ";@]@ ";
    printf "@[<1>deep_font_angle =@ "; print_option (print_font_angle) o_f0;
    printf ";@]@ "; printf "@[<1>deep_font_size =@ ";
    print_option (print_natural) o_n; printf ";@]@ ";
    printf "@[<1>deep_font_weight =@ ";
    print_option (print_font_weight) o_f1; printf ";@]@ "; printf "@,}@]"

and print_font_angle = function
  | Angle_italic -> printf "Angle_italic"
  | Angle_normal -> printf "Angle_normal"
  | Angle_oblique -> printf "Angle_oblique"

and print_font_weight = function
  | Weight_normal -> printf "Weight_normal"
  | Weight_bold -> printf "Weight_bold"

and print_deep_port = function
  {deep_port_number = n; deep_port_name = p; deep_port_bindings = d; } ->
    printf "@[<1>{"; printf "@[<1>deep_port_number =@ "; print_natural n;
    printf ";@]@ "; printf "@[<1>deep_port_name =@ "; print_port_name p;
    printf ";@]@ "; printf "@[<1>deep_port_bindings =@ ";
    print_deep_bindings d; printf ";@]@ "; printf "@,}@]"

and print_deep_ports = (function l_d -> print_list (print_deep_port) l_d)

and print_deep_tag = (function d -> print_deep_value d)

and print_deep_rotation = (function n -> print_natural n)

and print_deep_mirror = (function b -> print_bool b)

and print_deep_annotation_position = function
  {xpos = n; ypos = n0; } ->
    printf "@[<1>{"; printf "@[<1>xpos =@ "; print_natural n; printf ";@]@ ";
    printf "@[<1>ypos =@ "; print_natural n0; printf ";@]@ "; printf "@,}@]";;

let rec print_deep_orientation = function
  | Orientation_right -> printf "Orientation_right"
  | Orientation_left -> printf "Orientation_left"
  | Orientation_up -> printf "Orientation_up"
  | Orientation_down -> printf "Orientation_down";;

let rec print_deep_placement = function
  | Deep_placement_normal -> printf "Deep_placement_normal"
  | Deep_placement_alternate -> printf "Deep_placement_alternate";;

let rec print_deep_font_and_color = function
  | Deep_background d ->
     printf "@[<1>(%s@ " "Deep_background"; print_deep_color d; printf ")@]"
  | Deep_drop_shadow b ->
     printf "@[<1>(%s@ " "Deep_drop_shadow"; print_bool b; printf ")@]"
  | Deep_font d ->
     printf "@[<1>(%s@ " "Deep_font"; print_deep_font d; printf ")@]"
  | Deep_foreground d ->
     printf "@[<1>(%s@ " "Deep_foreground"; print_deep_color d; printf ")@]";;

(** {6 Implementations} *)
let rec print_deep_ports_description = function
  {port_nin = n; port_nout = n0; port_enable = b; port_trigger = b0;
   port_state = b1; port_niin = n1; port_niout = n2; port_ifaction = b2; 
  } ->
    printf "@[<1>{"; printf "@[<1>port_nin =@ "; print_natural n;
    printf ";@]@ "; printf "@[<1>port_nout =@ "; print_natural n0;
    printf ";@]@ "; printf "@[<1>port_enable =@ "; print_bool b;
    printf ";@]@ "; printf "@[<1>port_trigger =@ "; print_bool b0;
    printf ";@]@ "; printf "@[<1>port_state =@ "; print_bool b1;
    printf ";@]@ "; printf "@[<1>port_niin =@ "; print_natural n1;
    printf ";@]@ "; printf "@[<1>port_niout =@ "; print_natural n2;
    printf ";@]@ "; printf "@[<1>port_ifaction =@ "; print_bool b2;
    printf ";@]@ "; printf "@,}@]";;

let rec print_deep_block_default = function
  | Deep_block_mirror d ->
     printf "@[<1>(%s@ " "Deep_block_mirror"; print_deep_mirror d;
     printf ")@]"
  | Deep_block_name_placement d ->
     printf "@[<1>(%s@ " "Deep_block_name_placement"; print_deep_placement d;
     printf ")@]"
  | Deep_block_orientation d ->
     printf "@[<1>(%s@ " "Deep_block_orientation"; print_deep_orientation d;
     printf ")@]"
  | Deep_block_rotation d ->
     printf "@[<1>(%s@ " "Deep_block_rotation"; print_deep_rotation d;
     printf ")@]"
  | Deep_block_show_name b ->
     printf "@[<1>(%s@ " "Deep_block_show_name"; print_bool b; printf ")@]"
  | Deep_block_ports d ->
     printf "@[<1>(%s@ " "Deep_block_ports"; print_deep_ports d; printf ")@]"
  | Deep_block_ports_description d ->
     printf "@[<1>(%s@ " "Deep_block_ports_description";
     print_deep_ports_description d; printf ")@]"
  | Deep_block_font_and_color d ->
     printf "@[<1>(%s@ " "Deep_block_font_and_color";
     print_deep_font_and_color d; printf ")@]"

and print_deep_block_defaults =
  (function l_d -> print_list (print_deep_block_default) l_d);;

let rec print_deep_block_parameter_defaults = function
  {deep_block_type = b; deep_parameter_defaults = d; } ->
    printf "@[<1>{"; printf "@[<1>deep_block_type =@ "; print_block_type b;
    printf ";@]@ "; printf "@[<1>deep_parameter_defaults =@ ";
    print_deep_bindings d; printf ";@]@ "; printf "@,}@]"

and print_deep_annotation_defaults =
  (function l_d -> print_list (print_deep_annotation_default) l_d)

and print_deep_annotation_default =
  (function p_d ->
    print_poly_annotation_default (print_deep_font_and_color) p_d)

and print_deep_line_default = (function d -> print_deep_font d);;

let rec print_deep_model_defaults = function
  {deep_model_block_defaults = d; deep_model_block_parameter_defaults = l_d;
   deep_model_annotation_defaults = d0; deep_model_line_defaults = d1; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_model_block_defaults =@ ";
    print_deep_block_defaults d; printf ";@]@ ";
    printf "@[<1>deep_model_block_parameter_defaults =@ ";
    print_list (print_deep_block_parameter_defaults) l_d; printf ";@]@ ";
    printf "@[<1>deep_model_annotation_defaults =@ ";
    print_deep_annotation_defaults d0; printf ";@]@ ";
    printf "@[<1>deep_model_line_defaults =@ "; print_deep_line_default d1;
    printf ";@]@ "; printf "@,}@]";;

let rec print_deep_block pr_a = function
  | Deep_block_reference d_a ->
     printf "@[<1>(%s@ " "Deep_block_reference";
     print_deep_block_reference (pr_a) d_a; printf ")@]"
  | Deep_block_regular d_a ->
     printf "@[<1>(%s@ " "Deep_block_regular";
     print_deep_block_regular (pr_a) d_a; printf ")@]"

and print_deep_block_reference pr_a = function
  {deep_block_ref_name = b; deep_block_ref_sid = o_d;
   deep_block_ref_source_type = b0; deep_block_ref_source_block = b1;
   deep_block_ref_body = l_a; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_block_ref_name =@ ";
    print_block_name b; printf ";@]@ "; printf "@[<1>deep_block_ref_sid =@ ";
    print_option (print_deep_sid) o_d; printf ";@]@ ";
    printf "@[<1>deep_block_ref_source_type =@ "; print_block_source_type b0;
    printf ";@]@ "; printf "@[<1>deep_block_ref_source_block =@ ";
    print_block_source_block b1; printf ";@]@ ";
    printf "@[<1>deep_block_ref_body =@ "; print_list (pr_a) l_a;
    printf ";@]@ "; printf "@,}@]"

and print_deep_block_regular pr_a = function
  {deep_block_reg_name = b; deep_block_reg_sid = o_d;
   deep_block_reg_type = b0; deep_block_reg_body = l_a; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_block_reg_name =@ ";
    print_block_name b; printf ";@]@ "; printf "@[<1>deep_block_reg_sid =@ ";
    print_option (print_deep_sid) o_d; printf ";@]@ ";
    printf "@[<1>deep_block_reg_type =@ "; print_block_type b0;
    printf ";@]@ "; printf "@[<1>deep_block_reg_body =@ ";
    print_list (pr_a) l_a; printf ";@]@ "; printf "@,}@]"

and print_deep_sid = (function b -> print_block_sid b);;

let rec print_deep_block_item = function
  | Deep_block_position d ->
     printf "@[<1>(%s@ " "Deep_block_position"; print_deep_position d;
     printf ")@]"
  | Deep_block_sid d ->
     printf "@[<1>(%s@ " "Deep_block_sid"; print_deep_sid d; printf ")@]"
  | Deep_block_tag d ->
     printf "@[<1>(%s@ " "Deep_block_tag"; print_deep_tag d; printf ")@]"
  | Deep_block_default d ->
     printf "@[<1>(%s@ " "Deep_block_default"; print_deep_block_default d;
     printf ")@]"
  | Deep_block_binding d ->
     printf "@[<1>(%s@ " "Deep_block_binding"; print_deep_binding d;
     printf ")@]"

and print_deep_block_items =
  (function l_d -> print_list (print_deep_block_item) l_d);;

let rec print_deep_line = function
  | Deep_line_connection d ->
     printf "@[<1>(%s@ " "Deep_line_connection"; print_deep_line_body d;
     printf ")@]"
  | Deep_line_directed d ->
     printf "@[<1>(%s@ " "Deep_line_directed"; print_deep_line_body d;
     printf ")@]"

and print_deep_line_body = function
  {deep_line_font = o_d; deep_line_source = o_c;
   deep_line_destination = o_c0; deep_line_branches = l_d;
   deep_line_name = o_l; deep_line_labels = o_l0; deep_line_points = o_d0; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_line_font =@ ";
    print_option (print_deep_font) o_d; printf ";@]@ ";
    printf "@[<1>deep_line_source =@ "; print_option (print_connector) o_c;
    printf ";@]@ "; printf "@[<1>deep_line_destination =@ ";
    print_option (print_connector) o_c0; printf ";@]@ ";
    printf "@[<1>deep_line_branches =@ "; print_list (print_deep_branch) l_d;
    printf ";@]@ "; printf "@[<1>deep_line_name =@ ";
    print_option (print_line_name) o_l; printf ";@]@ ";
    printf "@[<1>deep_line_labels =@ "; print_option (print_labels) o_l0;
    printf ";@]@ "; printf "@[<1>deep_line_points =@ ";
    print_option (print_deep_points) o_d0; printf ";@]@ "; printf "@,}@]"

and print_deep_point = function
  {deep_x = n; deep_y = n0; } ->
    printf "@[<1>{"; printf "@[<1>deep_x =@ "; print_natural n;
    printf ";@]@ "; printf "@[<1>deep_y =@ "; print_natural n0;
    printf ";@]@ "; printf "@,}@]"

and print_deep_points = (function l_d -> print_list (print_deep_point) l_d)

and print_deep_branch = function
  | Deep_branch_connection (c, d) ->
     printf "@[<1>(%s@ " "Deep_branch_connection"; printf "@[<1>(";
     print_connect_type c; printf ",@ "; print_deep_branch_body d;
     printf ")@]"; printf ")@]"
  | Deep_branch_directed d ->
     printf "@[<1>(%s@ " "Deep_branch_directed"; print_deep_branch_body d;
     printf ")@]"

and print_deep_branch_body = function
  {deep_branch_source = o_c; deep_branch_destination = o_c0;
   deep_branch_branches = l_d; deep_branch_labels = o_l;
   deep_branch_points = o_d; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_branch_source =@ ";
    print_option (print_connector) o_c; printf ";@]@ ";
    printf "@[<1>deep_branch_destination =@ ";
    print_option (print_connector) o_c0; printf ";@]@ ";
    printf "@[<1>deep_branch_branches =@ ";
    print_list (print_deep_branch) l_d; printf ";@]@ ";
    printf "@[<1>deep_branch_labels =@ "; print_option (print_labels) o_l;
    printf ";@]@ "; printf "@[<1>deep_branch_points =@ ";
    print_option (print_deep_points) o_d; printf ";@]@ "; printf "@,}@]"

and print_deep_annotation = function
  {deep_annotation_name = a; deep_annotation_position = d;
   deep_annotation_font = d0; deep_annotation_graphical = d1;
   deep_annotation_defaults = d2; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_annotation_name =@ ";
    print_annotation_name a; printf ";@]@ ";
    printf "@[<1>deep_annotation_position =@ ";
    print_deep_annotation_position d; printf ";@]@ ";
    printf "@[<1>deep_annotation_font =@ "; print_deep_font d0;
    printf ";@]@ "; printf "@[<1>deep_annotation_graphical =@ ";
    print_deep_font_and_colors d1; printf ";@]@ ";
    printf "@[<1>deep_annotation_defaults =@ ";
    print_deep_annotation_defaults d2; printf ";@]@ "; printf "@,}@]"

and print_deep_font_and_colors =
  (function l_d -> print_list (print_deep_font_and_color) l_d);;

let rec print_deep_block_body_element = function
  | Deep_block_bindings d ->
     printf "@[<1>(%s@ " "Deep_block_bindings"; print_deep_block_items d;
     printf ")@]"
  | Deep_block_array d ->
     printf "@[<1>(%s@ " "Deep_block_array"; print_deep_array_description d;
     printf ")@]"
  | Deep_block_system d ->
     printf "@[<1>(%s@ " "Deep_block_system"; print_deep_system d;
     printf ")@]"

and print_deep_system = function
  {deep_system_name = s; deep_system_location = d; deep_system_bindings = d0;
   deep_system_blocks = d1; deep_system_lines = d2;
   deep_system_annotations = d3; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_system_name =@ "; print_system_name s;
    printf ";@]@ "; printf "@[<1>deep_system_location =@ ";
    print_deep_location d; printf ";@]@ ";
    printf "@[<1>deep_system_bindings =@ "; print_deep_bindings d0;
    printf ";@]@ "; printf "@[<1>deep_system_blocks =@ ";
    print_deep_system_blocks d1; printf ";@]@ ";
    printf "@[<1>deep_system_lines =@ "; print_deep_lines d2; printf ";@]@ ";
    printf "@[<1>deep_system_annotations =@ "; print_deep_annotations d3;
    printf ";@]@ "; printf "@,}@]"

and print_deep_location = (function d -> print_deep_position d)

and print_deep_array_description = (function a -> print_array_description a)

and print_deep_lines = (function l_d -> print_list (print_deep_line) l_d)

and print_deep_annotations =
  (function l_d -> print_list (print_deep_annotation) l_d)

and print_deep_system_blocks =
  (function l_d -> print_list (print_deep_system_block) l_d)

and print_deep_system_block =
  (function d_d -> print_deep_block (print_deep_block_body_element) d_d);;

(*
type deep_configuration_set = {
  deep_configuration_object_id : natural;
  deep_configuration_vendor_bindings : array_items;
  deep_configuration_vendor_special : vendor_items;
  deep_configuration_vendor_name : vendor_name;
  deep_configuration_name : config_name;
}

and deep_configuration_sets = deep_configuration_set list
;;
*)
let rec print_deep_model_configuration_section = function
  {deep_graphical_parameters = l_g; deep_configuration_bindings = h_t_i_d;
   deep_vendor_bindings = v; deep_model_configurations = d;
   deep_model_configuration_id = m; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_graphical_parameters =@ ";
    print_list (print_graphical_interface_item) l_g; printf ";@]@ ";
    printf "@[<1>deep_configuration_bindings =@ ";
    Hash_table_print.print_t (print_ident) (print_deep_value) h_t_i_d;
    printf ";@]@ "; printf "@[<1>deep_vendor_bindings =@ ";
    print_vendor_bindings v; printf ";@]@ ";
    printf "@[<1>deep_model_configurations =@ ";
    print_deep_model_configurations d; printf ";@]@ ";
    printf "@[<1>deep_model_configuration_id =@ ";
    print_model_configuration_id m; printf ";@]@ "; printf "@,}@]"

and print_vendor_bindings =
  (function l_v -> print_list (print_vendor_binding) l_v)

and print_deep_model_configurations =
  (function l_d -> print_list (print_deep_model_configuration) l_d)

and print_deep_model_configuration = function
  {deep_configuration_object_id = n; deep_configuration_vendor_bindings = v;
   deep_configuration_vendor_components = v0; deep_configuration_name = c; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_configuration_object_id =@ ";
    print_natural n; printf ";@]@ ";
    printf "@[<1>deep_configuration_vendor_bindings =@ ";
    print_vendor_items v; printf ";@]@ ";
    printf "@[<1>deep_configuration_vendor_components =@ ";
    print_vendor_components v0; printf ";@]@ ";
    printf "@[<1>deep_configuration_name =@ "; print_config_name c;
    printf ";@]@ "; printf "@,}@]"

and print_vendor_components =
  (function l_v -> print_list (print_vendor_component) l_v)

and print_vendor_component =
  (function (c, d) ->
    printf "@[<1>("; print_component_name c; printf ",@ ";
    print_deep_bindings d; printf ")@]");;

let rec print_deep_model_body = function
  {deep_model_name = m; deep_model_configuration_section = d;
   deep_model_workspace = d0; deep_model_defaults = d1;
   deep_model_system = d2; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_model_name =@ "; print_model_name m;
    printf ";@]@ "; printf "@[<1>deep_model_configuration_section =@ ";
    print_deep_model_configuration_section d; printf ";@]@ ";
    printf "@[<1>deep_model_workspace =@ "; print_deep_model_workspace d0;
    printf ";@]@ "; printf "@[<1>deep_model_defaults =@ ";
    print_deep_model_defaults d1; printf ";@]@ ";
    printf "@[<1>deep_model_system =@ "; print_deep_system d2;
    printf ";@]@ "; printf "@,}@]"

and print_deep_model_workspace =
  (function l_d -> print_list (print_deep_model_workspace_item) l_d)

and print_deep_model_workspace_item = function
  | Deep_code_workspace d ->
     printf "@[<1>(%s@ " "Deep_code_workspace";
     print_deep_model_code_workspace_item d; printf ")@]"
  | Deep_file_data_workspace d ->
     printf "@[<1>(%s@ " "Deep_file_data_workspace";
     print_deep_model_file_data_workspace_item d; printf ")@]"

and print_deep_model_code_workspace_item = function
  {workspace_data_source = o_s; workspace_code = s; } ->
    printf "@[<1>{"; printf "@[<1>workspace_data_source =@ ";
    print_option (print_quoted_string) o_s; printf ";@]@ ";
    printf "@[<1>workspace_code =@ "; print_quoted_string s; printf ";@]@ ";
    printf "@,}@]"

and print_deep_model_file_data_workspace_item = function
  {workspace_file_data = s; workspace_mat_file_name = o_s; } ->
    printf "@[<1>{"; printf "@[<1>workspace_file_data =@ ";
    print_quoted_string s; printf ";@]@ ";
    printf "@[<1>workspace_mat_file_name =@ ";
    print_option (print_quoted_string) o_s; printf ";@]@ "; printf "@,}@]";;

let rec print_deep_model_implementation = function
  {deep_model_body = d; deep_model_matdata = m; deep_model_stateflow = s; } ->
    printf "@[<1>{"; printf "@[<1>deep_model_body =@ ";
    print_deep_model_body d; printf ";@]@ ";
    printf "@[<1>deep_model_matdata =@ "; print_matdata_records m;
    printf ";@]@ "; printf "@[<1>deep_model_stateflow =@ ";
    print_stateflow_section_items s; printf ";@]@ "; printf "@,}@]";;

(** {6 Interfaces} *)
let rec print_deep_block_interface_binding =
  (function i_d ->
    print_ident_binding (print_deep_block_interface_parameter_type) i_d)

and print_deep_block_interface_parameter_type = function
  | Parameter_type_bool -> printf "Parameter_type_bool"
  | Parameter_type_string -> printf "Parameter_type_string"
  | Parameter_type_enum -> printf "Parameter_type_enum"
  | Parameter_type_matrix -> printf "Parameter_type_matrix"
  | Parameter_type_list -> printf "Parameter_type_list"
  | Parameter_type_rectangle -> printf "Parameter_type_rectangle";;

let rec print_deep_block_interface_body pr_ty = function
  {deep_block_interface_type = t; deep_block_interface_source_block = b;
   deep_block_interface_ports_description = d;
   deep_block_interface_parameters = d0; 
  } ->
    printf "@[<1>{"; printf "@[<1>deep_block_interface_type =@ "; pr_ty t;
    printf ";@]@ "; printf "@[<1>deep_block_interface_source_block =@ ";
    print_block_source_block b; printf ";@]@ ";
    printf "@[<1>deep_block_interface_ports_description =@ ";
    print_deep_ports_description d; printf ";@]@ ";
    printf "@[<1>deep_block_interface_parameters =@ ";
    print_deep_block_interface_bindings d0; printf ";@]@ "; printf "@,}@]"

and print_deep_block_interface_bindings =
  (function l_d -> print_list (print_deep_block_interface_binding) l_d);;

let rec print_deep_block_interface = function
  | Deep_block_interface_simulink d_b ->
     printf "@[<1>(%s@ " "Deep_block_interface_simulink";
     print_deep_block_interface_body (print_block_type) d_b; printf ")@]"
  | Deep_block_interface_subsystem d_b ->
     printf "@[<1>(%s@ " "Deep_block_interface_subsystem";
     print_deep_block_interface_body (print_block_source_type) d_b;
     printf ")@]"
  | Deep_block_interface_s_function d_b ->
     printf "@[<1>(%s@ " "Deep_block_interface_s_function";
     print_deep_block_interface_body (print_block_source_type) d_b;
     printf ")@]";;

let rec print_deep_interface = function
  | Deep_block_interfaces d ->
     printf "@[<1>(%s@ " "Deep_block_interfaces";
     print_deep_block_interfaces d; printf ")@]"

and print_deep_block_interfaces =
  (function l_d -> print_list (print_deep_block_interface) l_d);;

let rec print_deep_implementation = function
  | Deep_implementation_model d ->
     printf "@[<1>(%s@ " "Deep_implementation_model";
     print_deep_model_implementation d; printf ")@]"
  | Deep_implementation_library d ->
     printf "@[<1>(%s@ " "Deep_implementation_library";
     print_deep_model_implementation d; printf ")@]";;

let rec print_deep_mdl_file = function
  | Deep_implementation d ->
     printf "@[<1>(%s@ " "Deep_implementation"; print_deep_implementation d;
     printf ")@]"
  | Deep_interface d ->
     printf "@[<1>(%s@ " "Deep_interface"; print_deep_interface d;
     printf ")@]";;

(* End of Camlpp generated code *)
