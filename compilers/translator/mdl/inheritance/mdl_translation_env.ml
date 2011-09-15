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

(* The management of the definitional environment for the translation of a
   system.
   It must comprise all the stuff necessary to inherit and translate:
   - the defaults sections got from the beginning of the system definition,
   - the interface table defining available builtin blocks and the various
   type constraints or range constraints of their parameters.
*)

open Mdl_basics;;
open Mdl_deep_ast;;
open Mdl_basics_explicit_ast;;
open Mdl_basics_to_explicit_ast;;
open Mdl_interface_explicit_ast;;
open Mdl_implementation_explicit_ast;;
open Mdl_explicit_ast;;

let binding_table_of_list bindings =
  let len = List.length bindings in
  let tbl = Hashtbl.create len in
  let enter_binding bdg =
    let {bound_ident = id; bound_value = _v; } = bdg in
    if Hashtbl.mem tbl id then
      Warnings.warning
        (Printf.sprintf
           "binding_table_of_list: duplicate binding for identifier %s" id);
    Hashtbl.add tbl id bdg in
  List.iter enter_binding bindings;
  tbl
;;

type translation_env = {
  te_block_property_defaults : explicit_binding_table;
  te_block_parameter_defaults : explicit_binding_table;
  te_interface : Mdl_interface_explicit_ast.explicit_interface_table;
}
;;

(*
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
*)
