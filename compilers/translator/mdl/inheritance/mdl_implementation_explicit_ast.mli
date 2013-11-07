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

open Ident;;
open Mdl_ast;;
open Mdl_deep_ast;;
open Mdl_basics_explicit_ast;;

type explicit_block_name = block_name;;

type explicit_block_graphical = {
  explicit_block_name : explicit_block_name;
  explicit_block_background_color : explicit_color;
  explicit_block_foreground_color : explicit_color;
  explicit_block_mirror : explicit_mirror;
  explicit_block_ports : explicit_ports;
  explicit_block_ports_description : explicit_ports_description;
  explicit_block_position : explicit_position;
  explicit_block_rotation : explicit_rotation;
  explicit_block_show_name : explicit_show_name;
(*  explicit_block_treat_as_atomic_unit : explicit_treat_as_atomic_unit;*)
}
(** The interface block definition for graphical properties.
   The intrinsic properties are those properties that must be given for each
   block, either explicitely in a binding of the block, or inherited from
   the MDL file (system or library) in the block default section or
   in the block parameter default section.
*)
;;

type explicit_block_optional_graphical = {
  explicit_block_drop_shadow : explicit_drop_shadow option;
  explicit_block_font : explicit_font;
  explicit_block_name_placement : explicit_placement option;
  explicit_block_sid : explicit_sid option;
  explicit_block_state : explicit_state option;
  explicit_block_tag : explicit_tag option;
}
(** Optional properties that may not be defined at all.
    Potentially useful for translation to ScicosLab. *)
;;

type explicit_binding_table = explicit_value Binding.ident_binding_table
(** A table that defines bindings of a block: it can specifies the value of
 proper block parameters as well as other bindings of a block. *)
;;

type explicit_block_bindings = {
  explicit_block_parameters : explicit_binding_table;
  explicit_block_specific_binding_table : explicit_binding_table;
  explicit_block_graphical : explicit_block_graphical;
  explicit_block_optional_graphical : explicit_block_optional_graphical;
}
(** Block explicit bindings are made of all the properties defined for a block:
    - field [explicit_block_parameters]: the block actual parameter values as
      specified in the block or inherited,
    - field [explicit_block_specific_binding_table]: other block specific
      bindings defined in the block, properly stored in a table of bindings,
    - field [explicit_block_graphical]: the graphical properties of the
      block, as specified or inherited,
    - field [explicit_block_optional_graphical]: other (optional)
      graphical properties.
*)
;;

(** {6 Blocks and systems} *)

type explicit_block =
  | Explicit_block_reference of explicit_block_reference
  | Explicit_block_regular of explicit_block_regular

and explicit_block_reference = {
  explicit_block_ref_name : block_name;
  explicit_block_ref_sid : explicit_sid option;
  explicit_block_ref_type : explicit_block_type;
  explicit_block_ref_source_block : block_source_block;
  explicit_block_ref_body : explicit_block_body;
  explicit_block_ref_known : bool;
}

and explicit_block_regular = {
  explicit_block_reg_name : block_name;
  explicit_block_reg_sid : explicit_sid option;
  explicit_block_reg_type : explicit_block_type;
  explicit_block_reg_body : explicit_block_body;
  explicit_block_reg_known : bool;
  explicit_block_reg_treat_as_atomic_unit :
    Mdl_basics_explicit_ast.explicit_treat_as_atomic_unit;
}

and explicit_block_body = {
  explicit_block_bindings : explicit_block_bindings;
  explicit_block_array : explicit_array option;
  explicit_block_system : explicit_system option;
  explicit_block_object : explicit_object option;
}

and explicit_system = {
  explicit_system_name : system_name;
  explicit_system_location : deep_location;
  explicit_system_bindings : explicit_binding_table;
  explicit_system_blocks : explicit_blocks;
  explicit_system_lines : explicit_lines;
  explicit_system_annotations : explicit_annotations;
}

and explicit_array = deep_array_description
(** A synonym for Mdl_ast.array_description *)
and explicit_object = deep_object_description
(** A synonym for Mdl_ast.object_description *)

and explicit_blocks = explicit_block list

and explicit_lines = explicit_line list
and explicit_annotations = explicit_annotation list

and explicit_line_body = {
  explicit_line_font : explicit_font;
  explicit_line_source : connector;
  explicit_line_destination : connector option;
  explicit_line_branches : deep_branch list;
  explicit_line_name : line_name option;
  explicit_line_labels : labels option;
  explicit_line_points : deep_points option;
}

and explicit_line =
  | Explicit_line_connection of explicit_line_body
  | Explicit_line_directed of explicit_line_body

and explicit_annotation = {
  explicit_annotation_name : annotation_name;
  explicit_annotation_position : deep_annotation_position;
  explicit_annotation_font : explicit_font;
  explicit_annotation_graphical : deep_font_and_colors;
  explicit_annotation_graphical_defaults : explicit_annotation_graphical_defaults;
}

and explicit_annotation_graphical_defaults = explicit_annotation_graphical_default list
and explicit_annotation_graphical_default = deep_annotation_graphical_default
;;

(** {6 The model definition} *)

type explicit_model = {
  explicit_model_body : explicit_model_body;
  explicit_matdata : matdata_records;
  explicit_stateflow : stateflow_section_items;
}

and explicit_model_body = {
  explicit_model_name : model_name;
  explicit_model_explicit_file_name : Path.explicit_file_name;
  explicit_model_configuration : explicit_model_configuration;
  explicit_model_workspace : explicit_model_workspace;
  explicit_model_system : explicit_system;
}

and explicit_model_workspace = deep_model_workspace_item list

and explicit_model_configuration = {
  explicit_graphical_parameters : graphical_interface_item list;
  explicit_configuration_bindings : (ident, deep_value) Hash_table.t;
  explicit_vendor_bindings : vendor_bindings;
  explicit_active_configuration : deep_model_configuration option;
  explicit_configurations : deep_model_configurations;
  explicit_configuration_set_section : model_configuration_set_section;
}
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
