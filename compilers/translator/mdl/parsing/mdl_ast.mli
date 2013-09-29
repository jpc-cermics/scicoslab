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

open Name;;
open Ident;;
open Binding;;
open Mdl_basics;;
open Mdl_block_types;;

type 'a ast_node = {
  ast_loc : Location.t;
  ast_desc : 'a;
}
;;

type model_name = Name.name
and interface_name = Mdl_configuration.interface_name
and prop_name = name
and class_name = name
and object_name = name
and block_name = name
and block_source_block = Name.path
and block_source_type = name
and line_name = name
and config_name = name
and backupclass_name = name
and system_name = name
and array_name = name
and annotation_name = name
and ui_name = name
and matstruct_name = name
;;

type tag = name
and mirror = bool
;;

type line_type =
   | Connection

and connect_type =
  | Dest_src
  | Dest_dest
  | Src_dest
  | Src_src

and array_type =
  | Struct
  | Cell
  | Handle
  | Array_type of string

and object_type = name
and matstruct_type = name
;;

type naturals = Mdl_basics.natural list;;

type file_name = string;;

type mdl_string = string * string list;;

type integer_matrix = int array array;;

type object_id = natural;;

type zorder = string;;

(* Polymorphic [ident_binding] type constructor is defined in
  module basics/[Binding] *)
type simple_values = simple_value list
and simple_value =
  | Bool of bool
  | Float of string
  | Int of string
  | String of string
  | Mdl_string of mdl_string
;;

type simple_binding = simple_value Binding.ident_binding;;

type model_values = model_value list
and model_value =
  | Value_simple of simple_value
  | Value_ident of ident
  | Value_vector of simple_values
  | Value_matrix of model_values
  | Value_bindings of bindings

and bindings = binding list
and binding = model_value Binding.ident_binding
;;

type 'font_and_color poly_annotation_graphical_default =
  | Font_and_color of 'font_and_color
  | Horizontal_alignment of horizontal_alignment
  | Vertical_alignment of vertical_alignment
  | Text_as_click_cb of bool
  | Click_fcn of string
  | Tex_mode of bool
  | Interpreter of string

and horizontal_alignment =
  | Alignment_Center
  | Alignment_Left
  | Alignment_Right

and vertical_alignment =
  | Alignment_Top
  | Alignment_Middle
  | Alignment_Bottom
;;

type font_items = font_item list
and font_item =
  | Font_angle of string
  | Font_name of font_name
  | Font_size of natural
  | Font_weight of string
;;

type font_and_color =
  | Background of color
  | Drop_shadow of bool
  | Font_item of font_item
  | Foreground of color

and color = string
;;

type block_graphical_defaults = block_graphical_default list
and block_graphical_default =
  | Block_mirror of mirror
  | Block_name_placement of string
  | Block_orientation of string
  | Block_rotation of natural
  | Block_show_name of bool
  | Block_zorder of zorder
  | Block_font_and_color of font_and_color
;;

type block_parameter_defaults_list = block_parameter_defaults list
and block_parameter_defaults = {
  block_type : block_type;
  parameter_defaults : bindings;
}
;;

type line_graphical_defaults = line_graphical_default list
and line_graphical_default =
  | Line_font_item of font_item
;;

type mask_graphical_defaults = mask_graphical_default list
and mask_graphical_default = binding
and mask_parameter_defaults = mask_parameter_default list
and mask_parameter_default = binding
;;

type annotation_graphical_defaults = annotation_graphical_default list
and annotation_graphical_default = font_and_color poly_annotation_graphical_default
;;

type lines = line list
and line =
  | Line of line_items

and line_items = line_item list
and line_item =
  | Line_name of line_name
  | Line_type of line_type
  | Line_labels of labels
  | Line_points of points
  | Line_source of source
  | Line_target of target
  | Line_graphical_default of line_graphical_default

and source =
  | Source of connector

and target =
  | Target_destination of destination
  | Target_branch of branch

and connector = {
  connector_block : block_name;
  connector_port : port_value;
}

and port_value =
  | Port_trigger
  | Port_enable
  | Port_state
  | Port_number of natural
  | Port_ident of ident

and destination =
  | Destination of connector

and branch =
  | Branch of branch_items

and branch_items = branch_item list
and branch_item =
  | Branch_type of connect_type
  | Branch_labels of labels
  | Branch_points of points
  | Branch_source of source
  | Branch_target of target

and points = integer_matrix

and labels = integer_matrix
;;

type annotations = annotation list
and annotation =
  | Annotation of annotation_items

and annotation_items = annotation_item list
and annotation_item =
  | Annotation_name of name
  | Annotation_sid of block_sid
  | Annotation_tag of string
  | Annotation_position of position
  | Annotation_zorder of zorder
  | Annotation_graphical_default of annotation_graphical_default

and block_sid =
  | Sid_natural of natural
  | Sid_string of string

and position = naturals
;;

type array_description = {
  array_type : array_type;
  array_dimension : dimension;
  array_bindings : array_items;
  array_propname : prop_name;
}

and dimension = simple_value

and array_items = array_item list
and array_item =
  | Array_name of array_name
  | Array_sub_array of array_description
  | Array_custom_property of array_custom_property
  | Array_matstruct of matstruct_items
  | Array_object of object_description
  | Array_vendor_binding of vendor_binding
  | Array_vendor_configset of vendor_name * vendor_items
  | Array_binding of binding

and vendor_binding = {
  vendor_name : vendor_name;
  config_name : config_name;
  vendor_items : vendor_items;
}

and vendor_items = vendor_item list
and vendor_item =
  | Vendor_object_id of object_id
  | Vendor_classname of class_name
  | Vendor_backupclass of backupclass_name
  | Vendor_propname of prop_name
  | Vendor_binding of array_item

and vendor_name =
  | Simulink
  | Scicos
  | Ui of ui_name

and array_custom_property = {
  custom_property_type : block_interface_parameter_type;
  custom_property_enum_str_pairs : enum_string_pairs;
  custom_property_name : prop_name;
  custom_property_value : simple_value;
}

and matstruct_items = matstruct_item list
and matstruct_item =
  | Matstruct_type of matstruct_type
  | Matstruct_name of matstruct_name
  | Matstruct_binding of binding

and block_interface_parameter_type = string

and enum_string_pairs = enum_string_pair list
and enum_string_pair = (simple_value * name)

and object_description = {
  object_id : object_id;
  object_classname : class_name option;
  object_propname : prop_name option;
  object_items : object_items;
}

and object_items = object_item list
and object_item =
  | Object_type of object_type
  | Object_name of object_name
  | Object_vendor_binding of vendor_item
  | Object_array of array_description
  | Object_item of object_description
  | Object_binding of binding
;;

type blocks = block list
and block =
  | Block of block_items

and block_items = block_item list
and block_item =
  | Block_type of block_type
  | Block_name of block_name
  | Block_source_block of block_source_block
  | Block_source_type of block_source_type
  | Block_port of block_port
  | Block_ports_description of block_ports_description
  | Block_position of position
  | Block_tag of simple_value
  | Block_sid of block_sid
  | Block_state of simple_value
  | Block_array of array_description
  | Block_object of object_description
  | Block_system of system_section
  | Block_graphical_default of block_graphical_default
  | Block_binding of binding

and block_port = {
  port_number : natural;
  port_name : port_name;
  port_bindings : port_bindings;
}

and port_name = name option

and port_bindings = port_binding list
and port_binding =
  | Port_array of array_description
  | Port_vendor_binding of vendor_binding
  | Port_binding of binding

and block_ports_description = naturals

and system_section = {
  system_name : system_name;
  system_location : location;
  system_bindings : bindings;
  system_blocks : blocks;
  system_lines : lines;
  system_annotations : annotations;
}
and location = naturals
;;

type model_section = {
  model_name : model_name;
  configuration_set_parameters : configuration_set_parameters;
  model_configurations : model_configurations;
  model_configuration_set_section : model_configuration_set_section;
  workspace_section : workspace_section;
  block_graphical_defaults_section : block_graphical_defaults;
  block_parameter_defaults_section : block_parameter_defaults list;
  annotation_graphical_defaults_section : annotation_graphical_defaults;
  line_graphical_defaults_section : line_graphical_defaults;
  mask_graphical_defaults_section : mask_graphical_defaults;
  mask_parameter_defaults_section : mask_parameter_defaults;
  system_section : system_section;
}

and configuration_set_parameters = configuration_set_parameter list
and configuration_set_parameter =
  | Configuration_graphical_interface of graphical_interface_items
  | Configuration_object of object_description
  | Configuration_vendor_binding of vendor_binding
  | Configuration_binding of simple_binding

and graphical_interface_items = graphical_interface_item list
and graphical_interface_item =
  | Graphical_enableport of io_port_binding_items
  | Graphical_inport of io_port_binding_items
  | Graphical_outport of io_port_binding_items
  | Graphical_trigport of io_port_binding_items
  | Graphical_inport_number of natural
  | Graphical_outport_number of natural
  | Graphical_trigport_number of natural
  | Graphical_binding of binding

and io_port_binding_items = io_port_binding_item list
and io_port_binding_item =
  | Io_port_name of name
  | Io_port_binding of binding

and model_configurations = array_description list

and model_configuration_set_section = configuration_set option

and configuration_set = {
  configuration_vendor : vendor_name;
  configuration_name : config_name;
  configuration_propname : prop_name;
  configuration_object_id : natural;
}

and workspace_section = workspace_section_items option

and workspace_section_items = workspace_section_item list
and workspace_section_item =
  | Wsdatasource_item of string
  | Wsmatfilename_item of Path.file_name
  | Wssourcefilename_item of Path.file_name
  | Wsmcode_item of simple_value
  | Wsmdlfiledata_item of Path.file_name
;;

type matdata_section = matdata_section_item

and matdata_section_item = {
  matdata_num_records : natural;
  matdata_records : matdata_records;
}

and matdata_records = matdata_record list
and matdata_record = {
  matdata_record_tag : tag;
  matdata_record_data : string;
}
;;

type stateflow_section = stateflow_section_items

and stateflow_section_items =  stateflow_section_item list
and stateflow_section_item =
  | Stateflow_machine of stateflow_items
  | Stateflow_target of stateflow_items
  | Stateflow_chart of stateflow_items
  | Stateflow_event of stateflow_items
  | Stateflow_state of stateflow_items
  | Stateflow_junction of stateflow_items
  | Stateflow_transition of stateflow_items
  | Stateflow_data of stateflow_items
  | Stateflow_instance of stateflow_items

and stateflow_items = stateflow_item list
and stateflow_item =
  | Stateflow_trigger of ident
  | Stateflow_chart_ref of natural
  | Stateflow_machine_ref of simple_value
  | Stateflow_binding of binding
;;

type block_interface_parameters = block_interface_parameter list
and block_interface_parameter =
  block_interface_parameter_type ident_binding
;;

type block_interface = {
  block_interface_type : block_type;
  block_interface_source_type : block_source_type option;
  block_interface_source_block : block_source_block option;
  block_interface_ports_description : block_ports_description;
  block_interface_parameters : block_interface_parameters;
}
;;

type interface_section = {
    interface_name : interface_name;
    block_interfaces : block_interface list;
}
;;
(* and interface_section_item = *)
(*   | Block_interfaces of block_interface list *)
(* ;; *)

type implementation_section = implementation_section_item list
and implementation_section_item =
   | Implementation_library of model_section
   | Implementation_matdata of matdata_section
   | Implementation_model of model_section
   | Implementation_stateflow of stateflow_section
;;

type mdl_file =
   | Implementation of implementation_section
   | Interface of interface_section
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
