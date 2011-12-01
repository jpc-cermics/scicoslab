(* Beginning of ocamlprintc generated code *)

open Mdl_deep_ast;;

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

open Ident_print;;

open Name;;

open Name_print;;

open Mdl_basics;;

open Mdl_basics_print;;

open Mdl_block_types;;

open Mdl_block_types_print;;

open Mdl_ast;;

open Mdl_ast_print;;

(** {3 Deep values} *)


let rec print_component_name =
  (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_deep_binding =
  (fun ppf d_i -> print_ident_binding print_deep_value ppf d_i)

and print_deep_value ppf = function
  | Deep_bool b ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_bool"; Lib_print.print_bool ppf b;
     Format.fprintf ppf ")@]"
  | Deep_float s ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_float";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Deep_int s ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_int";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Deep_string s ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_string";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Deep_ident i ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_ident"; print_ident ppf i;
     Format.fprintf ppf ")@]"
  | Deep_bindings d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_bindings";
     print_deep_bindings ppf d; Format.fprintf ppf ")@]"
  | Deep_vector d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_vector"; print_deep_values ppf d;
     Format.fprintf ppf ")@]"
  | Deep_array d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_array"; print_deep_values ppf d;
     Format.fprintf ppf ")@]"

and print_deep_bindings =
  (fun ppf d_l -> Lib_print.print_List print_deep_binding ppf d_l)

and print_deep_values =
  (fun ppf d_l -> Lib_print.print_List print_deep_value ppf d_l)
;;

let rec print_deep_color ppf = function
  | Deep_red -> Format.fprintf ppf "Deep_red"
  | Deep_green -> Format.fprintf ppf "Deep_green"
  | Deep_blue -> Format.fprintf ppf "Deep_blue"
  | Deep_cyan -> Format.fprintf ppf "Deep_cyan"
  | Deep_magenta -> Format.fprintf ppf "Deep_magenta"
  | Deep_yellow -> Format.fprintf ppf "Deep_yellow"
  | Deep_white -> Format.fprintf ppf "Deep_white"
  | Deep_black -> Format.fprintf ppf "Deep_black"
  | Deep_grey -> Format.fprintf ppf "Deep_grey"
  | Deep_orange -> Format.fprintf ppf "Deep_orange"
  | Deep_lightred -> Format.fprintf ppf "Deep_lightred"
  | Deep_lightgreen -> Format.fprintf ppf "Deep_lightgreen"
  | Deep_lightblue -> Format.fprintf ppf "Deep_lightblue"
  | Deep_lightgrey -> Format.fprintf ppf "Deep_lightgrey"
  | Deep_darkred -> Format.fprintf ppf "Deep_darkred"
  | Deep_darkgreen -> Format.fprintf ppf "Deep_darkgreen"
  | Deep_darkblue -> Format.fprintf ppf "Deep_darkblue"
  | Deep_darkgrey -> Format.fprintf ppf "Deep_darkgrey"
  | Deep_rgb r ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_rgb"; print_rgb_color ppf r;
     Format.fprintf ppf ")@]"

and print_rgb_color ppf = function
  { red = f; green = f0; blue = f1; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>red =@ ";
    Lib_print.print_quoted_float ppf f; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>green =@ "; Lib_print.print_quoted_float ppf f0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>blue =@ ";
    Lib_print.print_quoted_float ppf f1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"
;;

let rec print_deep_position ppf = function
  { xmin = n; ymin = n0; xmax = n1; ymax = n2; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>xmin =@ ";
    print_natural ppf n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ymin =@ "; print_natural ppf n0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>xmax =@ ";
    print_natural ppf n1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ymax =@ "; print_natural ppf n2;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_deep_font ppf = function
  {
    deep_font_name = f_o;
    deep_font_angle = f_o0;
    deep_font_size = n_o;
    deep_font_weight = f_o1;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_font_name =@ ";
    Lib_print.print_Option print_font_name ppf f_o;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_font_angle =@ ";
    Lib_print.print_Option print_font_angle ppf f_o0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>deep_font_size =@ ";
    Lib_print.print_Option print_natural ppf n_o; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_font_weight =@ ";
    Lib_print.print_Option print_font_weight ppf f_o1;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_font_angle ppf = function
  | Angle_italic -> Format.fprintf ppf "Angle_italic"
  | Angle_normal -> Format.fprintf ppf "Angle_normal"
  | Angle_oblique -> Format.fprintf ppf "Angle_oblique"

and print_font_weight ppf = function
  | Weight_normal -> Format.fprintf ppf "Weight_normal"
  | Weight_bold -> Format.fprintf ppf "Weight_bold"

and print_deep_port ppf = function
  { deep_port_number = n; deep_port_name = p; deep_port_bindings = d; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_port_number =@ "; print_natural ppf n;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>deep_port_name =@ ";
    print_port_name ppf p; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_port_bindings =@ ";
    print_deep_bindings ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_ports =
  (fun ppf d_l -> Lib_print.print_List print_deep_port ppf d_l)

and print_deep_tag = (fun ppf d -> print_deep_value ppf d)

and print_deep_rotation = (fun ppf n -> print_natural ppf n)

and print_deep_mirror = (fun ppf b -> Lib_print.print_bool ppf b)

and print_deep_annotation_position ppf = function
  { xpos = n; ypos = n0; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>xpos =@ ";
    print_natural ppf n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ypos =@ "; print_natural ppf n0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"
;;

let rec print_deep_orientation ppf = function
  | Orientation_right -> Format.fprintf ppf "Orientation_right"
  | Orientation_left -> Format.fprintf ppf "Orientation_left"
  | Orientation_up -> Format.fprintf ppf "Orientation_up"
  | Orientation_down -> Format.fprintf ppf "Orientation_down"
;;

let rec print_deep_placement ppf = function
  | Deep_placement_normal -> Format.fprintf ppf "Deep_placement_normal"
  | Deep_placement_alternate -> Format.fprintf ppf "Deep_placement_alternate"
;;

let rec print_deep_font_and_color ppf = function
  | Deep_background d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_background";
     print_deep_color ppf d; Format.fprintf ppf ")@]"
  | Deep_drop_shadow b ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_drop_shadow";
     Lib_print.print_bool ppf b; Format.fprintf ppf ")@]"
  | Deep_font d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_font"; print_deep_font ppf d;
     Format.fprintf ppf ")@]"
  | Deep_foreground d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_foreground";
     print_deep_color ppf d; Format.fprintf ppf ")@]"
;;

(** {6 Implementations} *)


let rec print_deep_ports_description ppf = function
  {
    port_nin = n;
    port_nout = n0;
    port_enable = b;
    port_trigger = b0;
    port_state = b1;
    port_niin = n1;
    port_niout = n2;
    port_ifaction = b2;
  } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>port_nin =@ ";
    print_natural ppf n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>port_nout =@ "; print_natural ppf n0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>port_enable =@ ";
    Lib_print.print_bool ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>port_trigger =@ "; Lib_print.print_bool ppf b0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>port_state =@ ";
    Lib_print.print_bool ppf b1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>port_niin =@ "; print_natural ppf n1;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>port_niout =@ ";
    print_natural ppf n2; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>port_ifaction =@ "; Lib_print.print_bool ppf b2;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"
;;

let rec print_deep_block_default ppf = function
  | Deep_block_mirror d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_mirror";
     print_deep_mirror ppf d; Format.fprintf ppf ")@]"
  | Deep_block_name_placement d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_name_placement";
     print_deep_placement ppf d; Format.fprintf ppf ")@]"
  | Deep_block_orientation d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_orientation";
     print_deep_orientation ppf d; Format.fprintf ppf ")@]"
  | Deep_block_rotation d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_rotation";
     print_deep_rotation ppf d; Format.fprintf ppf ")@]"
  | Deep_block_show_name b ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_show_name";
     Lib_print.print_bool ppf b; Format.fprintf ppf ")@]"
  | Deep_block_ports d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_ports";
     print_deep_ports ppf d; Format.fprintf ppf ")@]"
  | Deep_block_ports_description d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_ports_description";
     print_deep_ports_description ppf d; Format.fprintf ppf ")@]"
  | Deep_block_font_and_color d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_font_and_color";
     print_deep_font_and_color ppf d; Format.fprintf ppf ")@]"

and print_deep_block_defaults =
  (fun ppf d_l -> Lib_print.print_List print_deep_block_default ppf d_l)
;;

let rec print_deep_block_parameter_defaults ppf = function
  { deep_block_type = b; deep_parameter_defaults = d; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_block_type =@ "; print_block_type ppf b;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_parameter_defaults =@ ";
    print_deep_bindings ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_annotation_defaults =
  (fun ppf d_l -> Lib_print.print_List print_deep_annotation_default ppf d_l)

and print_deep_annotation_default =
  (fun ppf d_p ->
    print_poly_annotation_default print_deep_font_and_color ppf d_p)

and print_deep_line_default = (fun ppf d -> print_deep_font ppf d)
;;

let rec print_deep_model_defaults ppf = function
  {
    deep_model_block_defaults = d;
    deep_model_block_parameter_defaults = d_l;
    deep_model_annotation_defaults = d0;
    deep_model_line_defaults = d1;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_model_block_defaults =@ ";
    print_deep_block_defaults ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_block_parameter_defaults =@ ";
    Lib_print.print_List print_deep_block_parameter_defaults ppf d_l;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_annotation_defaults =@ ";
    print_deep_annotation_defaults ppf d0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_line_defaults =@ ";
    print_deep_line_default ppf d1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"
;;

let rec print_deep_block pp_a ppf = function
  | Deep_block_reference a_d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_reference";
     print_deep_block_reference pp_a ppf a_d; Format.fprintf ppf ")@]"
  | Deep_block_regular a_d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_regular";
     print_deep_block_regular pp_a ppf a_d; Format.fprintf ppf ")@]"

and print_deep_block_reference pp_a ppf = function
  {
    deep_block_ref_name = b;
    deep_block_ref_sid = d_o;
    deep_block_ref_source_type = b0;
    deep_block_ref_source_block = b1;
    deep_block_ref_body = a_l;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_block_ref_name =@ ";
    print_block_name ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_ref_sid =@ ";
    Lib_print.print_Option print_deep_sid ppf d_o;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_ref_source_type =@ ";
    print_block_source_type ppf b0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_ref_source_block =@ ";
    print_block_source_block ppf b1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_ref_body =@ ";
    Lib_print.print_List pp_a ppf a_l; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_block_regular pp_a ppf = function
  {
    deep_block_reg_name = b;
    deep_block_reg_sid = d_o;
    deep_block_reg_type = b0;
    deep_block_reg_body = a_l;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_block_reg_name =@ ";
    print_block_name ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_reg_sid =@ ";
    Lib_print.print_Option print_deep_sid ppf d_o;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_reg_type =@ ";
    print_block_type ppf b0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_reg_body =@ ";
    Lib_print.print_List pp_a ppf a_l; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_sid = (fun ppf b -> print_block_sid ppf b)
;;

let rec print_deep_block_item ppf = function
  | Deep_block_position d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_position";
     print_deep_position ppf d; Format.fprintf ppf ")@]"
  | Deep_block_sid d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_sid"; print_deep_sid ppf d;
     Format.fprintf ppf ")@]"
  | Deep_block_tag d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_tag"; print_deep_tag ppf d;
     Format.fprintf ppf ")@]"
  | Deep_block_default d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_default";
     print_deep_block_default ppf d; Format.fprintf ppf ")@]"
  | Deep_block_binding d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_binding";
     print_deep_binding ppf d; Format.fprintf ppf ")@]"

and print_deep_block_items =
  (fun ppf d_l -> Lib_print.print_List print_deep_block_item ppf d_l)
;;

let rec print_deep_line ppf = function
  | Deep_line_connection d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_line_connection";
     print_deep_line_body ppf d; Format.fprintf ppf ")@]"
  | Deep_line_directed d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_line_directed";
     print_deep_line_body ppf d; Format.fprintf ppf ")@]"

and print_deep_line_body ppf = function
  {
    deep_line_font = d_o;
    deep_line_source = c_o;
    deep_line_destination = c_o0;
    deep_line_branches = d_l;
    deep_line_name = l_o;
    deep_line_labels = l_o0;
    deep_line_points = d_o0;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_line_font =@ ";
    Lib_print.print_Option print_deep_font ppf d_o;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_line_source =@ ";
    Lib_print.print_Option print_connector ppf c_o;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_line_destination =@ ";
    Lib_print.print_Option print_connector ppf c_o0;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_line_branches =@ ";
    Lib_print.print_List print_deep_branch ppf d_l;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>deep_line_name =@ ";
    Lib_print.print_Option print_line_name ppf l_o;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_line_labels =@ ";
    Lib_print.print_Option print_labels ppf l_o0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_line_points =@ ";
    Lib_print.print_Option print_deep_points ppf d_o0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_deep_point ppf = function
  { deep_x = n; deep_y = n0; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>deep_x =@ ";
    print_natural ppf n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_y =@ "; print_natural ppf n0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_deep_points =
  (fun ppf d_l -> Lib_print.print_List print_deep_point ppf d_l)

and print_deep_branch ppf = function
  | Deep_branch_connection (c, d) ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_branch_connection";
     Format.fprintf ppf "@[<1>("; Format.fprintf ppf "@[<1>(";
     print_connect_type ppf c; Format.fprintf ppf ",@ ";
     print_deep_branch_body ppf d; Format.fprintf ppf ")@]";
     Format.fprintf ppf "@,)@]"; Format.fprintf ppf ")@]"
  | Deep_branch_directed d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_branch_directed";
     print_deep_branch_body ppf d; Format.fprintf ppf ")@]"

and print_deep_branch_body ppf = function
  {
    deep_branch_source = c_o;
    deep_branch_destination = c_o0;
    deep_branch_branches = d_l;
    deep_branch_labels = l_o;
    deep_branch_points = d_o;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_branch_source =@ ";
    Lib_print.print_Option print_connector ppf c_o;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_branch_destination =@ ";
    Lib_print.print_Option print_connector ppf c_o0;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_branch_branches =@ ";
    Lib_print.print_List print_deep_branch ppf d_l;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_branch_labels =@ ";
    Lib_print.print_Option print_labels ppf l_o; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_branch_points =@ ";
    Lib_print.print_Option print_deep_points ppf d_o;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_deep_annotation ppf = function
  {
    deep_annotation_name = a;
    deep_annotation_position = d;
    deep_annotation_font = d0;
    deep_annotation_graphical = d1;
    deep_annotation_defaults = d2;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_annotation_name =@ ";
    print_annotation_name ppf a; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_annotation_position =@ ";
    print_deep_annotation_position ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_annotation_font =@ ";
    print_deep_font ppf d0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_annotation_graphical =@ ";
    print_deep_font_and_colors ppf d1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_annotation_defaults =@ ";
    print_deep_annotation_defaults ppf d2; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_font_and_colors =
  (fun ppf d_l -> Lib_print.print_List print_deep_font_and_color ppf d_l)
;;

let rec print_deep_block_body_element ppf = function
  | Deep_block_bindings d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_bindings";
     print_deep_block_items ppf d; Format.fprintf ppf ")@]"
  | Deep_block_array d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_array";
     print_deep_array_description ppf d; Format.fprintf ppf ")@]"
  | Deep_block_system d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_system";
     print_deep_system ppf d; Format.fprintf ppf ")@]"

and print_deep_system ppf = function
  {
    deep_system_name = s;
    deep_system_location = d;
    deep_system_bindings = d0;
    deep_system_blocks = d1;
    deep_system_lines = d2;
    deep_system_annotations = d3;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_system_name =@ "; print_system_name ppf s;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_system_location =@ ";
    print_deep_location ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_system_bindings =@ ";
    print_deep_bindings ppf d0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_system_blocks =@ ";
    print_deep_system_blocks ppf d1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_system_lines =@ "; print_deep_lines ppf d2;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_system_annotations =@ ";
    print_deep_annotations ppf d3; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_location = (fun ppf d -> print_deep_position ppf d)

and print_deep_array_description =
  (fun ppf a -> print_array_description ppf a)

and print_deep_lines =
  (fun ppf d_l -> Lib_print.print_List print_deep_line ppf d_l)

and print_deep_annotations =
  (fun ppf d_l -> Lib_print.print_List print_deep_annotation ppf d_l)

and print_deep_system_blocks =
  (fun ppf d_l -> Lib_print.print_List print_deep_system_block ppf d_l)

and print_deep_system_block =
  (fun ppf d_d -> print_deep_block print_deep_block_body_element ppf d_d)
;;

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


let rec print_deep_model_configuration_section ppf = function
  {
    deep_graphical_parameters = g_l;
    deep_configuration_bindings = i_d_h_t;
    deep_vendor_bindings = v;
    deep_object_bindings = o;
    deep_model_configurations = d;
    deep_model_configuration_id = m;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_graphical_parameters =@ ";
    Lib_print.print_List print_graphical_interface_item ppf g_l;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_configuration_bindings =@ ";
    Hash_table_print.print_t print_ident print_deep_value ppf i_d_h_t;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_vendor_bindings =@ ";
    print_vendor_bindings ppf v; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_object_bindings =@ ";
    print_object_bindings ppf o; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_configurations =@ ";
    print_deep_model_configurations ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_configuration_id =@ ";
    print_model_configuration_id ppf m; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_vendor_bindings =
  (fun ppf v_l -> Lib_print.print_List print_vendor_binding ppf v_l)

and print_object_bindings =
  (fun ppf o_l -> Lib_print.print_List print_object_binding ppf o_l)

and print_deep_model_configurations =
  (fun ppf d_l ->
    Lib_print.print_List print_deep_model_configuration ppf d_l)

and print_deep_model_configuration ppf = function
  {
    deep_configuration_object_id = n;
    deep_configuration_vendor_bindings = v;
    deep_configuration_vendor_components = v0;
    deep_configuration_name = c;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_configuration_object_id =@ ";
    print_natural ppf n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_configuration_vendor_bindings =@ ";
    print_vendor_items ppf v; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_configuration_vendor_components =@ ";
    print_vendor_components ppf v0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_configuration_name =@ ";
    print_config_name ppf c; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_vendor_components =
  (fun ppf v_l -> Lib_print.print_List print_vendor_component ppf v_l)

and print_vendor_component =
  (fun ppf (c, d) ->
    Format.fprintf ppf "@[<1>("; Format.fprintf ppf "@[<1>(";
    print_component_name ppf c; Format.fprintf ppf ",@ ";
    print_deep_bindings ppf d; Format.fprintf ppf ")@]";
    Format.fprintf ppf "@,)@]")
;;

let rec print_deep_model_body ppf = function
  {
    deep_model_name = m;
    deep_model_configuration_section = d;
    deep_model_workspace = d0;
    deep_model_defaults = d1;
    deep_model_system = d2;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_model_name =@ "; print_model_name ppf m;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_configuration_section =@ ";
    print_deep_model_configuration_section ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_workspace =@ ";
    print_deep_model_workspace ppf d0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_defaults =@ ";
    print_deep_model_defaults ppf d1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_system =@ ";
    print_deep_system ppf d2; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_model_workspace =
  (fun ppf d_l ->
    Lib_print.print_List print_deep_model_workspace_item ppf d_l)

and print_deep_model_workspace_item ppf = function
  | Deep_code_workspace d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_code_workspace";
     print_deep_model_code_workspace_item ppf d; Format.fprintf ppf ")@]"
  | Deep_file_data_workspace d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_file_data_workspace";
     print_deep_model_file_data_workspace_item ppf d;
     Format.fprintf ppf ")@]"

and print_deep_model_code_workspace_item ppf = function
  { workspace_data_source = s_o; workspace_code = s; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>workspace_data_source =@ ";
    Lib_print.print_Option Lib_print.print_quoted_string ppf s_o;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>workspace_code =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_model_file_data_workspace_item ppf = function
  { workspace_file_data = s; workspace_mat_file_name = s_o; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>workspace_file_data =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>workspace_mat_file_name =@ ";
    Lib_print.print_Option Lib_print.print_quoted_string ppf s_o;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"
;;

let rec print_deep_model_implementation ppf = function
  { deep_model_body = d; deep_model_matdata = m; deep_model_stateflow = s; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_model_body =@ ";
    print_deep_model_body ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_matdata =@ ";
    print_matdata_records ppf m; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_model_stateflow =@ ";
    print_stateflow_section_items ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"
;;

(** {6 Interfaces} *)


let rec print_deep_block_interface_binding =
  (fun ppf d_i ->
    print_ident_binding print_deep_block_interface_parameter_type ppf d_i)

and print_deep_block_interface_parameter_type ppf = function
  | Parameter_type_bool -> Format.fprintf ppf "Parameter_type_bool"
  | Parameter_type_string -> Format.fprintf ppf "Parameter_type_string"
  | Parameter_type_enum -> Format.fprintf ppf "Parameter_type_enum"
  | Parameter_type_matrix -> Format.fprintf ppf "Parameter_type_matrix"
  | Parameter_type_list -> Format.fprintf ppf "Parameter_type_list"
  | Parameter_type_rectangle -> Format.fprintf ppf "Parameter_type_rectangle"
;;

let rec print_deep_block_interface_body pp_ty ppf = function
  {
    deep_block_interface_type = t;
    deep_block_interface_source_block = b;
    deep_block_interface_ports_description = d;
    deep_block_interface_parameters = d0;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>deep_block_interface_type =@ "; pp_ty ppf t;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_interface_source_block =@ ";
    print_block_source_block ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_interface_ports_description =@ ";
    print_deep_ports_description ppf d; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>deep_block_interface_parameters =@ ";
    print_deep_block_interface_bindings ppf d0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_deep_block_interface_bindings =
  (fun ppf d_l ->
    Lib_print.print_List print_deep_block_interface_binding ppf d_l)
;;

let rec print_deep_block_interface ppf = function
  | Deep_block_interface_simulink b_d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_interface_simulink";
     print_deep_block_interface_body print_block_type ppf b_d;
     Format.fprintf ppf ")@]"
  | Deep_block_interface_subsystem b_d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_interface_subsystem";
     print_deep_block_interface_body print_block_source_type ppf b_d;
     Format.fprintf ppf ")@]"
  | Deep_block_interface_s_function b_d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_interface_s_function";
     print_deep_block_interface_body print_block_source_type ppf b_d;
     Format.fprintf ppf ")@]"
;;

let rec print_deep_interface ppf = function
  | Deep_block_interfaces d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_block_interfaces";
     print_deep_block_interfaces ppf d; Format.fprintf ppf ")@]"

and print_deep_block_interfaces =
  (fun ppf d_l -> Lib_print.print_List print_deep_block_interface ppf d_l)
;;

let rec print_deep_implementation ppf = function
  | Deep_implementation_model d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_implementation_model";
     print_deep_model_implementation ppf d; Format.fprintf ppf ")@]"
  | Deep_implementation_library d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_implementation_library";
     print_deep_model_implementation ppf d; Format.fprintf ppf ")@]"
;;

let rec print_deep_mdl_file ppf = function
  | Deep_implementation d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_implementation";
     print_deep_implementation ppf d; Format.fprintf ppf ")@]"
  | Deep_interface d ->
     Format.fprintf ppf "@[<1>(%s@ " "Deep_interface";
     print_deep_interface ppf d; Format.fprintf ppf ")@]"
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
