(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

(** From parse tree to deep syntax:
   - we perform various validity checks on the tree obtained from the parser,
   - we build explicit record representations of data instead of simple
     values with associated so-called property lists.
*)

open Ident;;
open Mdl_basics;;
open Mdl_block_types;;
open Mdl_ast;;

(** {3 Deep values} *)

type component_name = string
;;

type deep_binding = deep_value Binding.ident_binding

and deep_value =
  | Deep_bool of bool
  | Deep_float of string
  | Deep_int of string
  | Deep_string of string
  | Deep_ident of ident
  | Deep_bindings of deep_bindings
  | Deep_vector of deep_values
  | Deep_matrix of deep_values

and deep_bindings = deep_binding list
and deep_values = deep_value list
;;

type deep_color =
  | Deep_red
  | Deep_green
  | Deep_blue
  | Deep_cyan
  | Deep_magenta
  | Deep_yellow
  | Deep_white
  | Deep_black
  | Deep_grey
  | Deep_orange
  | Deep_lightred
  | Deep_lightgreen
  | Deep_lightblue
  | Deep_lightgrey
  | Deep_darkred
  | Deep_darkgreen
  | Deep_darkblue
  | Deep_darkgrey
  | Deep_rgb of rgb_color

and rgb_color = { red : float; green : float; blue : float; }
;;

type deep_position = {
  xmin : natural;
  ymin : natural;
  xmax : natural;
  ymax : natural;
}

and deep_font = {
  deep_font_name : font_name option;
  deep_font_angle : font_angle option;
  deep_font_size : natural option;
  deep_font_weight : font_weight option;
}

and font_angle =
  | Angle_italic
  | Angle_normal
  | Angle_oblique

and font_weight =
  | Weight_normal
  | Weight_bold

and deep_port = {
  deep_port_number : natural;
  deep_port_name : port_name;
  deep_port_bindings : deep_bindings;
}

and deep_ports = deep_port list

and deep_state = deep_value
and deep_tag = deep_value
and deep_rotation = natural
and deep_mirror = bool
and deep_zorder = int

and deep_annotation_position = {
  xpos : natural;
  ypos : natural;
}
;;

type deep_orientation =
  | Orientation_right
  | Orientation_left
  | Orientation_up
  | Orientation_down
;;

type deep_placement =
  | Deep_placement_normal
  | Deep_placement_alternate
;;

type deep_font_and_color =
  | Deep_background of deep_color
  | Deep_drop_shadow of bool
  | Deep_font of deep_font
  | Deep_foreground of deep_color
;;

(** {6 Implementations} *)

type deep_ports_description = {
  port_nin : natural;
  port_nout : natural;
  port_enable : bool;
  port_trigger : bool;
  port_state : bool;
  port_niin : natural;
  port_niout : natural;
  port_ifaction : bool;
}
;;

type deep_block_graphical_default =
  | Deep_block_mirror of deep_mirror
  | Deep_block_name_placement of deep_placement
  | Deep_block_orientation of deep_orientation
  | Deep_block_rotation of deep_rotation
  | Deep_block_show_name of bool
  | Deep_block_zorder of deep_zorder
  | Deep_block_ports of deep_ports
  | Deep_block_ports_description of deep_ports_description
  | Deep_block_font_and_color of deep_font_and_color

and deep_block_graphical_defaults = deep_block_graphical_default list
(** Essentially graphical defaults for all the blocks of a model. *)
;;

type deep_block_parameter_defaults = {
  deep_block_type : block_type;
  deep_parameter_defaults : deep_bindings;
}
(** Deep block parameter defaults: the model gives, for each block type, the
  non graphical defaults for the block parameters. *)

and deep_annotation_graphical_defaults = deep_annotation_graphical_default list

and deep_annotation_graphical_default = deep_font_and_color poly_annotation_graphical_default

and deep_line_graphical_default = deep_font

and deep_mask_graphical_defaults = deep_bindings
and deep_mask_parameter_defaults = deep_bindings
;;

type deep_model_defaults = {
  deep_model_block_graphical_defaults : deep_block_graphical_defaults;
  deep_model_block_parameter_defaults : deep_block_parameter_defaults list;
  deep_model_annotation_graphical_defaults : deep_annotation_graphical_defaults;
  deep_model_line_graphical_defaults : deep_line_graphical_default;
  deep_model_mask_graphical_defaults : deep_mask_graphical_defaults;
  deep_model_mask_parameter_defaults : deep_mask_parameter_defaults;
}
(** The defaults that the model gives:
    - the graphical defaults standing for all the blocks,
    - the parameter defaults standing for blocks of a given type,
    - the annotation and line defaults for all lines and annotations.
    - the graphical defaults standing for all the masked blocks,
    - the graphical defaults standing for masked blocks of a given type.
*)
;;

type 'a deep_block =
  | Deep_block_reference of 'a deep_block_reference
  | Deep_block_regular of 'a deep_block_regular

and 'a deep_block_reference = {
  deep_block_ref_name : block_name;
  deep_block_ref_sid : deep_sid option;
  deep_block_ref_source_type : block_source_type;
  deep_block_ref_source_block : block_source_block;
  deep_block_ref_body : 'a list;
}

and 'a deep_block_regular = {
  deep_block_reg_name : block_name;
  deep_block_reg_sid : deep_sid option;
  deep_block_reg_type : block_type;
  deep_block_reg_body : 'a list;
}

and deep_sid = Mdl_ast.block_sid
;;

type deep_block_item =
  | Deep_block_position of deep_position
  | Deep_block_sid of deep_sid
  | Deep_block_state of deep_state
  | Deep_block_tag of deep_tag
  | Deep_block_graphical_default of deep_block_graphical_default
  | Deep_block_binding of deep_binding

and deep_block_items = deep_block_item list
;;

type deep_line =
  | Deep_line_connection of deep_line_body
  | Deep_line_directed of deep_line_body

and deep_line_body = {
  deep_line_font : deep_font option;
  deep_line_source : connector option;
  deep_line_destination : connector option;
  deep_line_branches : deep_branch list;
  deep_line_name : line_name option;
  deep_line_labels : labels option;
  deep_line_points : deep_points option;
}

and deep_point = {
  deep_x : natural;
  deep_y : natural;
}

and deep_points = deep_point list

and deep_branch =
  | Deep_branch_connection of (connect_type * deep_branch_body)
  | Deep_branch_directed of deep_branch_body

and deep_branch_body = {
  deep_branch_source : connector option;
  deep_branch_destination : connector option;
  deep_branch_branches : deep_branch list;
  deep_branch_labels : labels option;
  deep_branch_points : deep_points option;
}

and deep_annotation = {
  deep_annotation_name : annotation_name;
  deep_annotation_position : deep_annotation_position;
  deep_annotation_font : deep_font;
  deep_annotation_graphical : deep_font_and_colors;
  deep_annotation_graphical_defaults : deep_annotation_graphical_defaults;
}

and deep_font_and_colors = deep_font_and_color list
;;

type deep_block_body_element =
  | Deep_block_bindings of deep_block_items
  | Deep_block_array of deep_array_description
  | Deep_block_object of deep_object_description
  | Deep_block_system of deep_system

and deep_system = {
  deep_system_name : system_name;
  deep_system_location : deep_location;
  deep_system_bindings : deep_bindings;
  deep_system_blocks : deep_system_blocks;
  deep_system_lines : deep_lines;
  deep_system_annotations : deep_annotations;
}

and deep_location = deep_position

and deep_array_description = {
  deep_array_type : array_type;
  deep_array_bindings : deep_array_items;
  deep_array_propname : prop_name;
}

and deep_array_items = deep_array_item array
and deep_array_item =
  | Deep_array_name of array_name
  | Deep_array_sub_array of deep_array_description
  | Deep_array_custom_property of array_custom_property
  | Deep_array_matstruct of matstruct_items
  | Deep_array_object of deep_object_description
  | Deep_array_vendor_binding of vendor_binding
  | Deep_array_vendor_configset of vendor_name * vendor_items
  | Deep_array_binding of deep_binding

and deep_object_description = {
  deep_object_id : object_id;
  deep_object_classname : class_name option;
  deep_object_propname : prop_name option;
  deep_object_items : deep_object_items;
}
and deep_object_items = deep_object_item list
and deep_object_item =
  | Deep_object_type of object_type
  | Deep_object_name of object_name
  | Deep_object_vendor_binding of vendor_item
  | Deep_object_array of deep_array_description
  | Deep_object_item of deep_object_description
  | Deep_object_binding of deep_binding

and deep_lines = deep_line list
and deep_annotations = deep_annotation list

and deep_system_blocks = deep_system_block list
and deep_system_block = deep_block_body_element deep_block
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

type deep_model_configuration_section = {
  deep_graphical_parameters : graphical_interface_item list;
  deep_configuration_bindings : (ident, deep_value) Hash_table.t;
  deep_vendor_bindings : vendor_bindings;
  deep_object_bindings : object_descriptions;
  deep_model_configurations : deep_model_configurations;
  deep_model_configuration_set_section : model_configuration_set_section;
}

and vendor_bindings = vendor_binding list

and object_descriptions = Mdl_ast.object_description list

and deep_model_configurations = deep_model_configuration list

and deep_model_configuration = {
  deep_configuration_name : config_name;
  deep_configuration_object_id : natural;
  deep_configuration_vendor_bindings : vendor_items;
  deep_configuration_vendor_components : vendor_components;
}

and vendor_components = vendor_component list

and vendor_component = (component_name * deep_bindings)
;;

type deep_model_body = {
  deep_model_name : model_name;
  deep_model_explicit_file_name : Path.explicit_file_name;
  deep_model_configuration_section :
    deep_model_configuration_section;
  deep_model_workspace : deep_model_workspace;
  deep_model_defaults : deep_model_defaults;
  deep_model_system : deep_system;
}

and deep_model_workspace = deep_model_workspace_item list

and deep_model_workspace_item =
  | Deep_code_workspace of deep_model_code_workspace_item
  | Deep_file_data_workspace of deep_model_file_data_workspace_item

and deep_model_code_workspace_item = {
  workspace_data_source : string option;
  workspace_code_source : deep_code_source;
}

and deep_code_source =
  | Code_source_string of string
  | Code_source_file of Path.file_name

and deep_model_file_data_workspace_item = {
  workspace_file_data : Path.file_name;
  workspace_mat_file_name : Path.file_name option;
}
;;

type deep_model_implementation = {
  deep_model_body : deep_model_body;
  deep_model_matdata : Mdl_ast.matdata_records;
  deep_model_stateflow : Mdl_ast.stateflow_section_items;
}
;;

(** {6 Interfaces} *)

type deep_block_interface_binding =
  deep_block_interface_parameter_type Binding.ident_binding
and deep_block_interface_parameter_type =
  | Parameter_type_bool
  | Parameter_type_string
  | Parameter_type_enum
  | Parameter_type_matrix
  | Parameter_type_list
  | Parameter_type_rectangle
;;

type 'ty deep_block_interface_body = {
  deep_block_interface_type : 'ty;
  deep_block_interface_source_block : block_source_block option;
  deep_block_interface_ports_description : deep_ports_description;
  deep_block_interface_parameters : deep_block_interface_bindings;
}

and  deep_block_interface_bindings = deep_block_interface_binding list
;;

type deep_block_interface =
   | Deep_block_interface_simulink of
       block_type deep_block_interface_body
   | Deep_block_interface_subsystem of
       block_source_type deep_block_interface_body
   | Deep_block_interface_s_function of
       block_source_type deep_block_interface_body
;;

type deep_interface = {
  deep_interface_name : interface_name;
  deep_interface_explicit_file_name : Path.explicit_file_name;
  deep_block_interfaces : deep_block_interfaces;
}

and deep_block_interfaces = deep_block_interface list
;;

type deep_implementation =
   | Deep_implementation_model of deep_model_implementation
   | Deep_implementation_library of deep_model_implementation
;;

type deep_simulink_file =
   | Deep_implementation of deep_implementation
   | Deep_interface of deep_interface
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
