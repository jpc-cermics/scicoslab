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

(* From deep syntax to completely explicit inherited tree:
   - de(*
let table_of_deep_block_properties deep_block_properties =
  let rec loop = function
    | [] -> 
    | prop :: props ->
      match prop with
      | Dbp_drop_shadow bool ->
        Hashtbl.add t ident { bound_ident = ident; bound_value = prop; }
      | Dbp_font deep_font
      | Dbp_name_placement deep_placement
      | Dbp_port deep_port
      | Dbp_show_name bool
      | Dbp_tag deep_tag
      | Dbp_binding deep_binding
      | Dbp_graphical deep_block_graphical
  in
  loop deep_block_properties
;;

let make_translation_env explicit_interface_table deep_model_defaults =
  match deep_model_defaults with
  | {
      dmd_block_property_defaults = deep_model_block_property_defaults;
      dmd_block_parameter_defaults = deep_model_block_parameter_defaults;
      dmd_annotation_defaults = _deep_model_annotation_defaults;
      dmd_line_defaults = _deep_model_line_defaults;
    } ->
 let explicit_block_defaults_table =
   binding_table_of_list deep_model_block_parameter_defaults
 and explicit_block_parameters_binding_table =
   let bindings =
     List.map
       (fun { dmdpd_type = block_type;
              dmbpd_properties = deep_block_property_list; } ->
        
        binding_table_of_list bindings)
       deep_model_block_parameter_defaults in
   binding_table_of_list bindings in
 {
  te_block_defaults = explicit_block_defaults_table;
  te_block_parameter_defaults = explicit_block_parameters_binding_table;
  te_interface = explicit_interface_table;
}
;;
*)faults sections are incorporated into values,
   - no more default sections in the resulting trees: all fields are explicit
     and checked with respect to various type or range constraints.
*)
open Mdl_deep_ast;;

let read_mdl_file fname =
  let dast = Mdl_to_deep_ast.read_mdl_file fname in
  match dast with
  | Deep_interface dis ->
    Configuration.set_source_file fname;
    Mdl_interface_to_explicit_ast.interface_to_explicit_ast dis
  | Deep_implementation ds ->
    let interfaces =
      Mdl_interface_to_explicit_ast.get_interfaces () in
    Configuration.set_source_file fname;
    Mdl_implementation_to_explicit_ast.implementation_to_explicit_ast
      interfaces ds
;;
