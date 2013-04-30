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

val get_interfaces : unit ->
  Mdl_interface_explicit_a(*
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
*)st.explicit_interfaces
;;

val get_pervasives_interface : unit ->
  Mdl_interface_explicit_ast.explicit_interface
;;

val interface_to_explicit_ast :
  Mdl_deep_ast.deep_interface ->
  Mdl_explicit_ast.explicit_mdl_file
;;
