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
(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Ident_print;;

open Mdl_ast_print;;

open Mdl_deep_ast_print;;

open Mdl_basics_explicit_ast_print;;

let print_explicit_block_name ppf = function | b -> print_block_name ppf b
;;

let print_explicit_block_graphical ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_block_name = e;
      Mdl_implementation_explicit_ast.explicit_block_background_color = e0;
      Mdl_implementation_explicit_ast.explicit_block_foreground_color = e1;
      Mdl_implementation_explicit_ast.explicit_block_mirror = e2;
      Mdl_implementation_explicit_ast.explicit_block_ports = e3;
      Mdl_implementation_explicit_ast.explicit_block_ports_description = e4;
      Mdl_implementation_explicit_ast.explicit_block_position = e5;
      Mdl_implementation_explicit_ast.explicit_block_rotation = e6;
      Mdl_implementation_explicit_ast.explicit_block_show_name = e7;
      Mdl_implementation_explicit_ast.explicit_block_as_atomic_unit = e8;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_block_name =@ ";
    print_explicit_block_name ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_background_color =@ ";
    print_explicit_color ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_foreground_color =@ ";
    print_explicit_color ppf e1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_mirror =@ ";
    print_explicit_mirror ppf e2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_ports =@ ";
    print_explicit_ports ppf e3; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_ports_description =@ ";
    print_explicit_ports_description ppf e4; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_position =@ ";
    print_explicit_position ppf e5; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_rotation =@ ";
    print_explicit_rotation ppf e6; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_show_name =@ ";
    print_explicit_show_name ppf e7; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_as_atomic_unit =@ ";
    print_explicit_as_atomic_unit ppf e8; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let print_explicit_block_optional_graphical ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_block_drop_shadow = e_o;
      Mdl_implementation_explicit_ast.explicit_block_font = e;
      Mdl_implementation_explicit_ast.explicit_block_name_placement = e_o0;
      Mdl_implementation_explicit_ast.explicit_block_sid = e_o1;
      Mdl_implementation_explicit_ast.explicit_block_state = e_o2;
      Mdl_implementation_explicit_ast.explicit_block_tag = e_o3;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_block_drop_shadow =@ ";
    Lib_print.print_Option print_explicit_drop_shadow ppf e_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_font =@ ";
    print_explicit_font ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_name_placement =@ ";
    Lib_print.print_Option print_explicit_placement ppf e_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_sid =@ ";
    Lib_print.print_Option print_explicit_sid ppf e_o1;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_state =@ ";
    Lib_print.print_Option print_explicit_state ppf e_o2;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_tag =@ ";
    Lib_print.print_Option print_explicit_tag ppf e_o3;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let print_explicit_binding_table ppf = function
  | e_b_i ->
    Binding_print.print_ident_binding_table print_explicit_value ppf e_b_i
;;

let print_explicit_block_bindings ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_block_parameters = e;
      Mdl_implementation_explicit_ast.explicit_block_specific_binding_table =
        e0;
      Mdl_implementation_explicit_ast.explicit_block_graphical = e1;
      Mdl_implementation_explicit_ast.explicit_block_optional_graphical = e2;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_block_parameters =@ ";
    print_explicit_binding_table ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_specific_binding_table =@ ";
    print_explicit_binding_table ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_graphical =@ ";
    print_explicit_block_graphical ppf e1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_optional_graphical =@ ";
    print_explicit_block_optional_graphical ppf e2;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let rec print_explicit_block ppf = function
  | Mdl_implementation_explicit_ast.Explicit_block_reference e ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_block_reference";
    print_explicit_block_reference ppf e; Format.fprintf ppf "%,@]"
  | Mdl_implementation_explicit_ast.Explicit_block_regular e ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_block_regular";
    print_explicit_block_regular ppf e; Format.fprintf ppf "%,@]"

and print_explicit_block_reference ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_block_ref_name = b;
      Mdl_implementation_explicit_ast.explicit_block_ref_sid = e_o;
      Mdl_implementation_explicit_ast.explicit_block_ref_type = e;
      Mdl_implementation_explicit_ast.explicit_block_ref_source_block = b0;
      Mdl_implementation_explicit_ast.explicit_block_ref_body = e0;
      Mdl_implementation_explicit_ast.explicit_block_ref_known = b1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_block_ref_name =@ ";
    print_block_name ppf b; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_ref_sid =@ ";
    Lib_print.print_Option print_explicit_sid ppf e_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_ref_type =@ ";
    print_explicit_block_type ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_ref_source_block =@ ";
    print_block_source_block ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_ref_body =@ ";
    print_explicit_block_body ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_ref_known =@ ";
    Lib_print.print_bool ppf b1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_explicit_block_regular ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_block_reg_name = b;
      Mdl_implementation_explicit_ast.explicit_block_reg_sid = e_o;
      Mdl_implementation_explicit_ast.explicit_block_reg_type = e;
      Mdl_implementation_explicit_ast.explicit_block_reg_body = e0;
      Mdl_implementation_explicit_ast.explicit_block_reg_known = b0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_block_reg_name =@ ";
    print_block_name ppf b; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_reg_sid =@ ";
    Lib_print.print_Option print_explicit_sid ppf e_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_reg_type =@ ";
    print_explicit_block_type ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_reg_body =@ ";
    print_explicit_block_body ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_reg_known =@ ";
    Lib_print.print_bool ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_explicit_block_body ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_block_bindings = e;
      Mdl_implementation_explicit_ast.explicit_block_array = e_o;
      Mdl_implementation_explicit_ast.explicit_block_system = e_o0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_block_bindings =@ ";
    print_explicit_block_bindings ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_array =@ ";
    Lib_print.print_Option print_explicit_array ppf e_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_block_system =@ ";
    Lib_print.print_Option print_explicit_system ppf e_o0;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_explicit_system ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_system_name = s;
      Mdl_implementation_explicit_ast.explicit_system_location = d;
      Mdl_implementation_explicit_ast.explicit_system_bindings = e;
      Mdl_implementation_explicit_ast.explicit_system_blocks = e0;
      Mdl_implementation_explicit_ast.explicit_system_lines = e1;
      Mdl_implementation_explicit_ast.explicit_system_annotations = e2;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_system_name =@ ";
    print_system_name ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_system_location =@ ";
    print_deep_location ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_system_bindings =@ ";
    print_explicit_binding_table ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_system_blocks =@ ";
    print_explicit_blocks ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_system_lines =@ ";
    print_explicit_lines ppf e1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_system_annotations =@ ";
    print_explicit_annotations ppf e2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_explicit_array ppf = function
  | d -> print_deep_array_description ppf d

and print_explicit_blocks ppf = function
  | e_l -> Lib_print.print_List print_explicit_block ppf e_l

and print_explicit_lines ppf = function
  | e_l -> Lib_print.print_List print_explicit_line ppf e_l

and print_explicit_annotations ppf = function
  | e_l -> Lib_print.print_List print_explicit_annotation ppf e_l

and print_explicit_line_body ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_line_font = e;
      Mdl_implementation_explicit_ast.explicit_line_source = c;
      Mdl_implementation_explicit_ast.explicit_line_destination = c_o;
      Mdl_implementation_explicit_ast.explicit_line_branches = d_l;
      Mdl_implementation_explicit_ast.explicit_line_name = l_o;
      Mdl_implementation_explicit_ast.explicit_line_labels = l_o0;
      Mdl_implementation_explicit_ast.explicit_line_points = d_o;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_line_font =@ ";
    print_explicit_font ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_line_source =@ ";
    print_connector ppf c; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_line_destination =@ ";
    Lib_print.print_Option print_connector ppf c_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_line_branches =@ ";
    Lib_print.print_List print_deep_branch ppf d_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_line_name =@ ";
    Lib_print.print_Option print_line_name ppf l_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_line_labels =@ ";
    Lib_print.print_Option print_labels ppf l_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_line_points =@ ";
    Lib_print.print_Option print_deep_points ppf d_o;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_explicit_line ppf = function
  | Mdl_implementation_explicit_ast.Explicit_line_connection e ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_line_connection";
    print_explicit_line_body ppf e; Format.fprintf ppf "%,@]"
  | Mdl_implementation_explicit_ast.Explicit_line_directed e ->
    Format.fprintf ppf "@[<1>%s@ " "Explicit_line_directed";
    print_explicit_line_body ppf e; Format.fprintf ppf "%,@]"

and print_explicit_annotation ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_annotation_name = a;
      Mdl_implementation_explicit_ast.explicit_annotation_position = d;
      Mdl_implementation_explicit_ast.explicit_annotation_font = e;
      Mdl_implementation_explicit_ast.explicit_annotation_graphical = d0;
      Mdl_implementation_explicit_ast.explicit_annotation_defaults = e0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_annotation_name =@ ";
    print_annotation_name ppf a; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_annotation_position =@ ";
    print_deep_annotation_position ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_annotation_font =@ ";
    print_explicit_font ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_annotation_graphical =@ ";
    print_deep_font_and_colors ppf d0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_annotation_defaults =@ ";
    print_explicit_annotation_defaults ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_explicit_annotation_defaults ppf = function
  | e_l -> Lib_print.print_List print_explicit_annotation_default ppf e_l

and print_explicit_annotation_default ppf = function
  | d -> print_deep_annotation_default ppf d
;;

let rec print_explicit_model ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_model_body = e;
      Mdl_implementation_explicit_ast.explicit_matdata = m;
      Mdl_implementation_explicit_ast.explicit_stateflow = s;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_model_body =@ ";
    print_explicit_model_body ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_matdata =@ ";
    print_matdata_records ppf m; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_stateflow =@ ";
    print_stateflow_section_items ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_explicit_model_body ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_model_name = m;
      Mdl_implementation_explicit_ast.explicit_model_configuration = e;
      Mdl_implementation_explicit_ast.explicit_model_workspace = e0;
      Mdl_implementation_explicit_ast.explicit_model_system = e1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_model_name =@ ";
    print_model_name ppf m; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_model_configuration =@ ";
    print_explicit_model_configuration ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_model_workspace =@ ";
    print_explicit_model_workspace ppf e0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_model_system =@ ";
    print_explicit_system ppf e1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_explicit_model_workspace ppf = function
  | d_l -> Lib_print.print_List print_deep_model_workspace_item ppf d_l

and print_explicit_model_configuration ppf = function
  | {
      Mdl_implementation_explicit_ast.explicit_graphical_parameters = g_l;
      Mdl_implementation_explicit_ast.explicit_configuration_bindings =
        i_d_h_t;
      Mdl_implementation_explicit_ast.explicit_vendor_bindings = v;
      Mdl_implementation_explicit_ast.explicit_active_configuration = d_o;
      Mdl_implementation_explicit_ast.explicit_configurations = d;
      Mdl_implementation_explicit_ast.explicit_configuration_set_section = m;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>explicit_graphical_parameters =@ ";
    Lib_print.print_List print_graphical_interface_item ppf g_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_configuration_bindings =@ ";
    Hash_table_print.print_t print_ident print_deep_value ppf i_d_h_t;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_vendor_bindings =@ ";
    print_vendor_bindings ppf v; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_active_configuration =@ ";
    Lib_print.print_Option print_deep_model_configuration ppf d_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_configurations =@ ";
    print_deep_model_configurations ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>explicit_configuration_set_section =@ ";
    print_model_configuration_set_section ppf m;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
