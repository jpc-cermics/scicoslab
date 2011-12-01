(* Beginning of ocamlprintc generated code *)

open Mdl_ast;;

(***********************************************************************)

(*                                                                     *)

(*                        SciCos compiler                              *)

(*                                                                     *)

(*            Pierre Weis                                              *)

(*                                                                     *)

(*                               INRIA Rocquencourt                    *)

(*                                                                     *)

(*  Copyright 2009 INRIA                                               *)

(*  Distributed only by permission.                                    *)

(*                                                                     *)

(***********************************************************************)


(* $Id$ *)


open Name;;

open Name_print;;

open Ident;;

open Ident_print;;

open Mdl_basics;;

open Mdl_basics_print;;

open Mdl_block_types;;

open Mdl_block_types_print;;

let rec print_ast_node pp_a ppf = function
  { ast_loc = l_t; ast_desc = a; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>ast_loc =@ ";
    Location_print.print_t ppf l_t; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>ast_desc =@ "; pp_a ppf a;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"
;;

(*
type name = Name.name ast_node
and path = Name.path ast_node
;;
*)


let rec print_model_name = (fun ppf n -> print_name ppf n)

and print_prop_name = (fun ppf n -> print_name ppf n)

and print_class_name = (fun ppf n -> print_name ppf n)

and print_block_name = (fun ppf n -> print_name ppf n)

and print_block_source_block = (fun ppf p -> print_path ppf p)

and print_block_source_type = (fun ppf n -> print_name ppf n)

and print_line_name = (fun ppf n -> print_name ppf n)

and print_config_name = (fun ppf n -> print_name ppf n)

and print_backupclass_name = (fun ppf n -> print_name ppf n)

and print_system_name = (fun ppf n -> print_name ppf n)

and print_array_name = (fun ppf n -> print_name ppf n)

and print_annotation_name = (fun ppf n -> print_name ppf n)

and print_ui_name = (fun ppf n -> print_name ppf n)
;;

let rec print_tag = (fun ppf n -> print_name ppf n)

and print_mirror = (fun ppf b -> Lib_print.print_bool ppf b)
;;

let rec print_line_type ppf = function
  | Connection -> Format.fprintf ppf "Connection"

and print_connect_type ppf = function
  | Dest_src -> Format.fprintf ppf "Dest_src"
  | Dest_dest -> Format.fprintf ppf "Dest_dest"
  | Src_dest -> Format.fprintf ppf "Src_dest"
  | Src_src -> Format.fprintf ppf "Src_src"

and print_array_type ppf = function
  | Struct -> Format.fprintf ppf "Struct" | Cell -> Format.fprintf ppf "Cell"
  | Handle -> Format.fprintf ppf "Handle"
;;

let rec print_block_interface_parameter_type =
  (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

(* in fact i > 0 *)

let rec print_natural = (fun ppf i -> Lib_print.print_quoted_int ppf i)
;;

let rec print_file_name = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_mdl_string =
  (fun ppf (s, s_l) ->
    Format.fprintf ppf "@[<1>("; Format.fprintf ppf "@[<1>(";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf ",@ ";
    Lib_print.print_List Lib_print.print_quoted_string ppf s_l;
    Format.fprintf ppf ")@]"; Format.fprintf ppf "@,)@]")
;;

let rec print_integer_matrix =
  (fun ppf i_a_a ->
    Lib_print.print_Array (Lib_print.print_Array Lib_print.print_quoted_int)
     ppf i_a_a)
;;

let rec print_object_id = (fun ppf n -> print_natural ppf n)
;;

(* Polymorphic [ident_binding] type constructor is defined in
  module basics/[Mdl_basics] *)

let rec print_binding =
  (fun ppf m_i -> print_ident_binding print_model_value ppf m_i)

and print_simple_binding =
  (fun ppf s_i -> print_ident_binding print_simple_value ppf s_i)

and print_model_value ppf = function
  | Value_simple s ->
     Format.fprintf ppf "@[<1>(%s@ " "Value_simple";
     print_simple_value ppf s; Format.fprintf ppf ")@]"
  | Value_ident i ->
     Format.fprintf ppf "@[<1>(%s@ " "Value_ident"; print_ident ppf i;
     Format.fprintf ppf ")@]"
  | Value_bindings b ->
     Format.fprintf ppf "@[<1>(%s@ " "Value_bindings"; print_bindings ppf b;
     Format.fprintf ppf ")@]"
  | Value_vector s ->
     Format.fprintf ppf "@[<1>(%s@ " "Value_vector";
     print_simple_values ppf s; Format.fprintf ppf ")@]"
  | Value_array m ->
     Format.fprintf ppf "@[<1>(%s@ " "Value_array"; print_model_values ppf m;
     Format.fprintf ppf ")@]"

and print_simple_value ppf = function
  | Bool b ->
     Format.fprintf ppf "@[<1>(%s@ " "Bool"; Lib_print.print_bool ppf b;
     Format.fprintf ppf ")@]"
  | Float s ->
     Format.fprintf ppf "@[<1>(%s@ " "Float";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Int s ->
     Format.fprintf ppf "@[<1>(%s@ " "Int";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | String s ->
     Format.fprintf ppf "@[<1>(%s@ " "String";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Mdl_string m ->
     Format.fprintf ppf "@[<1>(%s@ " "Mdl_string"; print_mdl_string ppf m;
     Format.fprintf ppf ")@]"

and print_block_sid ppf = function
  | Sid_natural n ->
     Format.fprintf ppf "@[<1>(%s@ " "Sid_natural"; print_natural ppf n;
     Format.fprintf ppf ")@]"
  | Sid_string s ->
     Format.fprintf ppf "@[<1>(%s@ " "Sid_string";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"

and print_bindings =
  (fun ppf b_l -> Lib_print.print_List print_binding ppf b_l)

and print_simple_values =
  (fun ppf s_l -> Lib_print.print_List print_simple_value ppf s_l)

and print_model_values =
  (fun ppf m_l -> Lib_print.print_List print_model_value ppf m_l)
;;

let rec print_poly_annotation_default pp_font_and_color ppf = function
  | Horizontal_alignment h ->
     Format.fprintf ppf "@[<1>(%s@ " "Horizontal_alignment";
     print_horizontal_alignment ppf h; Format.fprintf ppf ")@]"
  | Text_as_click_cb b ->
     Format.fprintf ppf "@[<1>(%s@ " "Text_as_click_cb";
     Lib_print.print_bool ppf b; Format.fprintf ppf ")@]"
  | Click_fcn s ->
     Format.fprintf ppf "@[<1>(%s@ " "Click_fcn";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Tex_mode b ->
     Format.fprintf ppf "@[<1>(%s@ " "Tex_mode"; Lib_print.print_bool ppf b;
     Format.fprintf ppf ")@]"
  | Vertical_alignment v ->
     Format.fprintf ppf "@[<1>(%s@ " "Vertical_alignment";
     print_vertical_alignment ppf v; Format.fprintf ppf ")@]"
  | Font_and_color f ->
     Format.fprintf ppf "@[<1>(%s@ " "Font_and_color";
     pp_font_and_color ppf f; Format.fprintf ppf ")@]"

and print_horizontal_alignment ppf = function
  | Alignment_Center -> Format.fprintf ppf "Alignment_Center"
  | Alignment_Left -> Format.fprintf ppf "Alignment_Left"
  | Alignment_Right -> Format.fprintf ppf "Alignment_Right"

and print_vertical_alignment ppf = function
  | Alignment_Top -> Format.fprintf ppf "Alignment_Top"
  | Alignment_Middle -> Format.fprintf ppf "Alignment_Middle"
  | Alignment_Bottom -> Format.fprintf ppf "Alignment_Bottom"
;;

let rec print_font_item ppf = function
  | Font_angle s ->
     Format.fprintf ppf "@[<1>(%s@ " "Font_angle";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Font_name f ->
     Format.fprintf ppf "@[<1>(%s@ " "Font_name"; print_font_name ppf f;
     Format.fprintf ppf ")@]"
  | Font_size n ->
     Format.fprintf ppf "@[<1>(%s@ " "Font_size"; print_natural ppf n;
     Format.fprintf ppf ")@]"
  | Font_weight s ->
     Format.fprintf ppf "@[<1>(%s@ " "Font_weight";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"

and print_font_items =
  (fun ppf f_l -> Lib_print.print_List print_font_item ppf f_l)
;;

let rec print_font_and_color ppf = function
  | Background c ->
     Format.fprintf ppf "@[<1>(%s@ " "Background"; print_color ppf c;
     Format.fprintf ppf ")@]"
  | Drop_shadow b ->
     Format.fprintf ppf "@[<1>(%s@ " "Drop_shadow";
     Lib_print.print_bool ppf b; Format.fprintf ppf ")@]"
  | Font_item f ->
     Format.fprintf ppf "@[<1>(%s@ " "Font_item"; print_font_item ppf f;
     Format.fprintf ppf ")@]"
  | Foreground c ->
     Format.fprintf ppf "@[<1>(%s@ " "Foreground"; print_color ppf c;
     Format.fprintf ppf ")@]"

and print_color = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_block_default ppf = function
  | Block_mirror m ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_mirror"; print_mirror ppf m;
     Format.fprintf ppf ")@]"
  | Block_name_placement s ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_name_placement";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Block_orientation s ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_orientation";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Block_rotation n ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_rotation"; print_natural ppf n;
     Format.fprintf ppf ")@]"
  | Block_show_name b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_show_name";
     Lib_print.print_bool ppf b; Format.fprintf ppf ")@]"
  | Block_font_and_color f ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_font_and_color";
     print_font_and_color ppf f; Format.fprintf ppf ")@]"

and print_block_defaults =
  (fun ppf b_l -> Lib_print.print_List print_block_default ppf b_l)
;;

let rec print_block_parameter_defaults ppf = function
  { block_type = b; parameter_defaults = b0; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>block_type =@ ";
    print_block_type ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>parameter_defaults =@ "; print_bindings ppf b0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_block_parameter_defaults_list =
  (fun ppf b_l ->
    Lib_print.print_List print_block_parameter_defaults ppf b_l)
;;

let rec print_line_default ppf = function
  | Line_font_item f ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_font_item"; print_font_item ppf f;
     Format.fprintf ppf ")@]"

and print_line_defaults =
  (fun ppf l_l -> Lib_print.print_List print_line_default ppf l_l)
;;

let rec print_annotation_default =
  (fun ppf f_p -> print_poly_annotation_default print_font_and_color ppf f_p)

and print_annotation_defaults =
  (fun ppf a_l -> Lib_print.print_List print_annotation_default ppf a_l)
;;

let rec print_line ppf = function
  | Line l ->
     Format.fprintf ppf "@[<1>(%s@ " "Line"; print_line_items ppf l;
     Format.fprintf ppf ")@]"

and print_line_items =
  (fun ppf l_l -> Lib_print.print_List print_line_item ppf l_l)

and print_line_item ppf = function
  | Line_name l ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_name"; print_line_name ppf l;
     Format.fprintf ppf ")@]"
  | Line_type l ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_type"; print_line_type ppf l;
     Format.fprintf ppf ")@]"
  | Line_labels l ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_labels"; print_labels ppf l;
     Format.fprintf ppf ")@]"
  | Line_points p ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_points"; print_points ppf p;
     Format.fprintf ppf ")@]"
  | Line_source s ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_source"; print_source ppf s;
     Format.fprintf ppf ")@]"
  | Line_target t ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_target"; print_target ppf t;
     Format.fprintf ppf ")@]"
  | Line_default l ->
     Format.fprintf ppf "@[<1>(%s@ " "Line_default";
     print_line_default ppf l; Format.fprintf ppf ")@]"

and print_source ppf = function
  | Source c ->
     Format.fprintf ppf "@[<1>(%s@ " "Source"; print_connector ppf c;
     Format.fprintf ppf ")@]"

and print_connector ppf = function
  { connector_block = b; connector_port = p; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>connector_block =@ "; print_block_name ppf b;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>connector_port =@ ";
    print_port_value ppf p; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_port_value ppf = function
  | Port_trigger -> Format.fprintf ppf "Port_trigger"
  | Port_enable -> Format.fprintf ppf "Port_enable"
  | Port_state -> Format.fprintf ppf "Port_state"
  | Port_number n ->
     Format.fprintf ppf "@[<1>(%s@ " "Port_number"; print_natural ppf n;
     Format.fprintf ppf ")@]"
  | Port_ident i ->
     Format.fprintf ppf "@[<1>(%s@ " "Port_ident"; print_ident ppf i;
     Format.fprintf ppf ")@]"

and print_target ppf = function
  | Target_destination d ->
     Format.fprintf ppf "@[<1>(%s@ " "Target_destination";
     print_destination ppf d; Format.fprintf ppf ")@]"
  | Target_branch b ->
     Format.fprintf ppf "@[<1>(%s@ " "Target_branch"; print_branch ppf b;
     Format.fprintf ppf ")@]"

and print_destination ppf = function
  | Destination c ->
     Format.fprintf ppf "@[<1>(%s@ " "Destination"; print_connector ppf c;
     Format.fprintf ppf ")@]"

and print_branch ppf = function
  | Branch b ->
     Format.fprintf ppf "@[<1>(%s@ " "Branch"; print_branch_items ppf b;
     Format.fprintf ppf ")@]"

and print_branch_item ppf = function
  | Branch_type c ->
     Format.fprintf ppf "@[<1>(%s@ " "Branch_type"; print_connect_type ppf c;
     Format.fprintf ppf ")@]"
  | Branch_labels l ->
     Format.fprintf ppf "@[<1>(%s@ " "Branch_labels"; print_labels ppf l;
     Format.fprintf ppf ")@]"
  | Branch_points p ->
     Format.fprintf ppf "@[<1>(%s@ " "Branch_points"; print_points ppf p;
     Format.fprintf ppf ")@]"
  | Branch_source s ->
     Format.fprintf ppf "@[<1>(%s@ " "Branch_source"; print_source ppf s;
     Format.fprintf ppf ")@]"
  | Branch_target t ->
     Format.fprintf ppf "@[<1>(%s@ " "Branch_target"; print_target ppf t;
     Format.fprintf ppf ")@]"

and print_branch_items =
  (fun ppf b_l -> Lib_print.print_List print_branch_item ppf b_l)

and print_points = (fun ppf i -> print_integer_matrix ppf i)

and print_labels = (fun ppf i -> print_integer_matrix ppf i)

and print_lines = (fun ppf l_l -> Lib_print.print_List print_line ppf l_l)
;;

let rec print_annotation ppf = function
  | Annotation a ->
     Format.fprintf ppf "@[<1>(%s@ " "Annotation";
     print_annotation_items ppf a; Format.fprintf ppf ")@]"

and print_annotation_items =
  (fun ppf a_l -> Lib_print.print_List print_annotation_item ppf a_l)

and print_annotation_item ppf = function
  | Annotation_name n ->
     Format.fprintf ppf "@[<1>(%s@ " "Annotation_name"; print_name ppf n;
     Format.fprintf ppf ")@]"
  | Annotation_position p ->
     Format.fprintf ppf "@[<1>(%s@ " "Annotation_position";
     print_position ppf p; Format.fprintf ppf ")@]"
  | Annotation_default a ->
     Format.fprintf ppf "@[<1>(%s@ " "Annotation_default";
     print_annotation_default ppf a; Format.fprintf ppf ")@]"

and print_position = (fun ppf n -> print_naturals ppf n)

and print_naturals =
  (fun ppf n_l -> Lib_print.print_List print_natural ppf n_l)

and print_annotations =
  (fun ppf a_l -> Lib_print.print_List print_annotation ppf a_l)
;;

let rec print_array_description ppf = function
  {
    array_type = a;
    array_dimension = d;
    array_bindings = a0;
    array_propname = p;
  } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>array_type =@ ";
    print_array_type ppf a; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>array_dimension =@ "; print_dimension ppf d;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>array_bindings =@ ";
    print_array_items ppf a0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>array_propname =@ "; print_prop_name ppf p;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_dimension = (fun ppf s -> print_simple_value ppf s)

and print_array_items =
  (fun ppf a_l -> Lib_print.print_List print_array_item ppf a_l)

and print_array_item ppf = function
  | Array_name a ->
     Format.fprintf ppf "@[<1>(%s@ " "Array_name"; print_array_name ppf a;
     Format.fprintf ppf ")@]"
  | Array_binding b ->
     Format.fprintf ppf "@[<1>(%s@ " "Array_binding"; print_binding ppf b;
     Format.fprintf ppf ")@]"
  | Array_vendor_bindings (v, c, v0) ->
     Format.fprintf ppf "@[<1>(%s@ " "Array_vendor_bindings";
     Format.fprintf ppf "@[<1>("; Format.fprintf ppf "@[<1>(";
     print_vendor_name ppf v; Format.fprintf ppf ",@ ";
     print_config_name ppf c; Format.fprintf ppf ",@ ";
     print_vendor_items ppf v0; Format.fprintf ppf ")@]";
     Format.fprintf ppf "@,)@]"; Format.fprintf ppf ")@]"
  | Array_configset (v, v0) ->
     Format.fprintf ppf "@[<1>(%s@ " "Array_configset";
     Format.fprintf ppf "@[<1>("; Format.fprintf ppf "@[<1>(";
     print_vendor_name ppf v; Format.fprintf ppf ",@ ";
     print_vendor_items ppf v0; Format.fprintf ppf ")@]";
     Format.fprintf ppf "@,)@]"; Format.fprintf ppf ")@]"
  | Array_sub_array a ->
     Format.fprintf ppf "@[<1>(%s@ " "Array_sub_array";
     print_array_description ppf a; Format.fprintf ppf ")@]"
  | Array_custom_property a ->
     Format.fprintf ppf "@[<1>(%s@ " "Array_custom_property";
     print_array_custom_property ppf a; Format.fprintf ppf ")@]"

and print_vendor_name ppf = function
  | Simulink -> Format.fprintf ppf "Simulink"
  | Scicos -> Format.fprintf ppf "Scicos"
  | Ui u ->
     Format.fprintf ppf "@[<1>(%s@ " "Ui"; print_ui_name ppf u;
     Format.fprintf ppf ")@]"

and print_vendor_items =
  (fun ppf v_l -> Lib_print.print_List print_vendor_item ppf v_l)

and print_vendor_item ppf = function
  | Vendor_object_id o ->
     Format.fprintf ppf "@[<1>(%s@ " "Vendor_object_id";
     print_object_id ppf o; Format.fprintf ppf ")@]"
  | Vendor_classname c ->
     Format.fprintf ppf "@[<1>(%s@ " "Vendor_classname";
     print_class_name ppf c; Format.fprintf ppf ")@]"
  | Vendor_backupclass b ->
     Format.fprintf ppf "@[<1>(%s@ " "Vendor_backupclass";
     print_backupclass_name ppf b; Format.fprintf ppf ")@]"
  | Vendor_propname p ->
     Format.fprintf ppf "@[<1>(%s@ " "Vendor_propname";
     print_prop_name ppf p; Format.fprintf ppf ")@]"
  | Vendor_binding a ->
     Format.fprintf ppf "@[<1>(%s@ " "Vendor_binding";
     print_array_item ppf a; Format.fprintf ppf ")@]"

and print_array_custom_property ppf = function
  {
    custom_property_type = b;
    custom_property_enum_str_pairs = e;
    custom_property_name = p;
    custom_property_value = s;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>custom_property_type =@ ";
    print_block_interface_parameter_type ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>custom_property_enum_str_pairs =@ ";
    print_enum_string_pairs ppf e; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>custom_property_name =@ ";
    print_prop_name ppf p; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>custom_property_value =@ ";
    print_simple_value ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_enum_string_pairs =
  (fun ppf e_l -> Lib_print.print_List print_enum_string_pair ppf e_l)

and print_enum_string_pair =
  (fun ppf (s, n) ->
    Format.fprintf ppf "@[<1>("; Format.fprintf ppf "@[<1>(";
    print_simple_value ppf s; Format.fprintf ppf ",@ "; print_name ppf n;
    Format.fprintf ppf ")@]"; Format.fprintf ppf "@,)@]")
;;

let rec print_block ppf = function
  | Block b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block"; print_block_items ppf b;
     Format.fprintf ppf ")@]"

and print_block_items =
  (fun ppf b_l -> Lib_print.print_List print_block_item ppf b_l)

and print_block_item ppf = function
  | Block_type b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_type"; print_block_type ppf b;
     Format.fprintf ppf ")@]"
  | Block_name b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_name"; print_block_name ppf b;
     Format.fprintf ppf ")@]"
  | Block_source_block b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_source_block";
     print_block_source_block ppf b; Format.fprintf ppf ")@]"
  | Block_source_type b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_source_type";
     print_block_source_type ppf b; Format.fprintf ppf ")@]"
  | Block_array a ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_array";
     print_array_description ppf a; Format.fprintf ppf ")@]"
  | Block_system s ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_system";
     print_system_section ppf s; Format.fprintf ppf ")@]"
  | Block_port b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_port"; print_block_port ppf b;
     Format.fprintf ppf ")@]"
  | Block_ports_description b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_ports_description";
     print_block_ports_description ppf b; Format.fprintf ppf ")@]"
  | Block_position p ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_position"; print_position ppf p;
     Format.fprintf ppf ")@]"
  | Block_sid b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_sid"; print_block_sid ppf b;
     Format.fprintf ppf ")@]"
  | Block_tag s ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_tag"; print_simple_value ppf s;
     Format.fprintf ppf ")@]"
  | Block_default b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_default";
     print_block_default ppf b; Format.fprintf ppf ")@]"
  | Block_binding b ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_binding"; print_binding ppf b;
     Format.fprintf ppf ")@]"

and print_block_ports_description = (fun ppf n -> print_naturals ppf n)

and print_block_port ppf = function
  { port_number = n; port_name = p; port_bindings = b; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>port_number =@ ";
    print_natural ppf n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>port_name =@ "; print_port_name ppf p;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>port_bindings =@ ";
    print_bindings ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_port_name =
  (fun ppf n_o -> Lib_print.print_Option print_name ppf n_o)

and print_system_section ppf = function
  {
    system_name = s;
    system_location = l;
    system_bindings = b;
    system_blocks = b0;
    system_lines = l0;
    system_annotations = a;
  } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>system_name =@ ";
    print_system_name ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>system_location =@ "; print_location ppf l;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>system_bindings =@ "; print_bindings ppf b;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>system_blocks =@ ";
    print_blocks ppf b0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>system_lines =@ "; print_lines ppf l0;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>system_annotations =@ ";
    print_annotations ppf a; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_location = (fun ppf n -> print_naturals ppf n)

and print_blocks = (fun ppf b_l -> Lib_print.print_List print_block ppf b_l)
;;

let rec print_model_section ppf = function
  {
    model_name = m;
    configuration_set_parameters = c;
    model_configurations = m0;
    model_configuration_id = m1;
    workspace_section = w;
    block_defaults_section = b;
    block_parameter_defaults_section = b_l;
    annotation_defaults_section = a;
    line_defaults_section = l;
    system_section = s;
  } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>model_name =@ ";
    print_model_name ppf m; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>configuration_set_parameters =@ ";
    print_configuration_set_parameters ppf c; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>model_configurations =@ ";
    print_model_configurations ppf m0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>model_configuration_id =@ ";
    print_model_configuration_id ppf m1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>workspace_section =@ ";
    print_workspace_section ppf w; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_defaults_section =@ ";
    print_block_defaults ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_parameter_defaults_section =@ ";
    Lib_print.print_List print_block_parameter_defaults ppf b_l;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>annotation_defaults_section =@ ";
    print_annotation_defaults ppf a; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>line_defaults_section =@ ";
    print_line_defaults ppf l; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>system_section =@ "; print_system_section ppf s;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@,}@]"

and print_configuration_set_parameters =
  (fun ppf c_l ->
    Lib_print.print_List print_configuration_set_parameter ppf c_l)

and print_configuration_set_parameter ppf = function
  | Configuration_graphical_interface g ->
     Format.fprintf ppf "@[<1>(%s@ " "Configuration_graphical_interface";
     print_graphical_interface_items ppf g; Format.fprintf ppf ")@]"
  | Configuration_binding s ->
     Format.fprintf ppf "@[<1>(%s@ " "Configuration_binding";
     print_simple_binding ppf s; Format.fprintf ppf ")@]"
  | Configuration_vendor_bindings v ->
     Format.fprintf ppf "@[<1>(%s@ " "Configuration_vendor_bindings";
     print_vendor_binding ppf v; Format.fprintf ppf ")@]"
  | Configuration_object_binding o ->
     Format.fprintf ppf "@[<1>(%s@ " "Configuration_object_binding";
     print_object_binding ppf o; Format.fprintf ppf ")@]"

and print_object_binding ppf = function
  {
    object_id = o;
    object_classname = c;
    object_propname = p;
    object_items = o0;
  } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>object_id =@ ";
    print_object_id ppf o; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>object_classname =@ "; print_class_name ppf c;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>object_propname =@ "; print_prop_name ppf p;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>object_items =@ ";
    print_object_items ppf o0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_object_items =
  (fun ppf o_l -> Lib_print.print_List print_object_item ppf o_l)

and print_object_item ppf = function
  | Object_vendor_binding v ->
     Format.fprintf ppf "@[<1>(%s@ " "Object_vendor_binding";
     print_vendor_item ppf v; Format.fprintf ppf ")@]"
  | Object_binding b ->
     Format.fprintf ppf "@[<1>(%s@ " "Object_binding"; print_binding ppf b;
     Format.fprintf ppf ")@]"
  | Object_array a ->
     Format.fprintf ppf "@[<1>(%s@ " "Object_array";
     print_array_description ppf a; Format.fprintf ppf ")@]"

and print_vendor_binding ppf = function
  { vendor_name = v; config_name = c; vendor_items = v0; } ->
    Format.fprintf ppf "@[<1>{"; Format.fprintf ppf "@[<1>vendor_name =@ ";
    print_vendor_name ppf v; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>config_name =@ "; print_config_name ppf c;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>vendor_items =@ ";
    print_vendor_items ppf v0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_graphical_interface_items =
  (fun ppf g_l ->
    Lib_print.print_List print_graphical_interface_item ppf g_l)

and print_graphical_interface_item ppf = function
  | Graphical_inport i ->
     Format.fprintf ppf "@[<1>(%s@ " "Graphical_inport";
     print_io_port_binding_items ppf i; Format.fprintf ppf ")@]"
  | Graphical_inport_number n ->
     Format.fprintf ppf "@[<1>(%s@ " "Graphical_inport_number";
     print_natural ppf n; Format.fprintf ppf ")@]"
  | Graphical_outport_number n ->
     Format.fprintf ppf "@[<1>(%s@ " "Graphical_outport_number";
     print_natural ppf n; Format.fprintf ppf ")@]"
  | Graphical_outport i ->
     Format.fprintf ppf "@[<1>(%s@ " "Graphical_outport";
     print_io_port_binding_items ppf i; Format.fprintf ppf ")@]"
  | Graphical_binding b ->
     Format.fprintf ppf "@[<1>(%s@ " "Graphical_binding";
     print_binding ppf b; Format.fprintf ppf ")@]"

and print_io_port_binding_items =
  (fun ppf i_l -> Lib_print.print_List print_io_port_binding_item ppf i_l)

and print_io_port_binding_item ppf = function
  | Io_port_name n ->
     Format.fprintf ppf "@[<1>(%s@ " "Io_port_name"; print_name ppf n;
     Format.fprintf ppf ")@]"
  | Io_port_binding b ->
     Format.fprintf ppf "@[<1>(%s@ " "Io_port_binding"; print_binding ppf b;
     Format.fprintf ppf ")@]"

and print_model_configurations = (fun ppf a -> print_array_description ppf a)

and print_model_configuration_id =
  (fun ppf c_o -> Lib_print.print_Option print_configuration_id ppf c_o)

and print_configuration_id ppf = function
  {
    configuration_vendor = v;
    configuration_name = c;
    configuration_propname = p;
    configuration_object_id = n;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>configuration_vendor =@ ";
    print_vendor_name ppf v; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>configuration_name =@ ";
    print_config_name ppf c; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>configuration_propname =@ ";
    print_prop_name ppf p; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>configuration_object_id =@ ";
    print_natural ppf n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_workspace_section =
  (fun ppf w_o ->
    Lib_print.print_Option print_workspace_section_items ppf w_o)

and print_workspace_section_items =
  (fun ppf w_l -> Lib_print.print_List print_workspace_section_item ppf w_l)

and print_workspace_section_item ppf = function
  | Wsdatasource_item s ->
     Format.fprintf ppf "@[<1>(%s@ " "Wsdatasource_item";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Wsmatfilename_item s ->
     Format.fprintf ppf "@[<1>(%s@ " "Wsmatfilename_item";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
  | Wsmcode_item s ->
     Format.fprintf ppf "@[<1>(%s@ " "Wsmcode_item";
     print_simple_value ppf s; Format.fprintf ppf ")@]"
  | Wsmdlfiledata_item s ->
     Format.fprintf ppf "@[<1>(%s@ " "Wsmdlfiledata_item";
     Lib_print.print_quoted_string ppf s; Format.fprintf ppf ")@]"
;;

let rec print_matdata_section =
  (fun ppf m -> print_matdata_section_item ppf m)

and print_matdata_section_item ppf = function
  { matdata_num_records = n; matdata_records = m; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>matdata_num_records =@ "; print_natural ppf n;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>matdata_records =@ ";
    print_matdata_records ppf m; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_matdata_records =
  (fun ppf m_l -> Lib_print.print_List print_matdata_record ppf m_l)

and print_matdata_record ppf = function
  { matdata_record_tag = t; matdata_record_data = s; } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>matdata_record_tag =@ "; print_tag ppf t;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>matdata_record_data =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"
;;

let rec print_stateflow_section =
  (fun ppf s -> print_stateflow_section_items ppf s)

and print_stateflow_section_items =
  (fun ppf s_l -> Lib_print.print_List print_stateflow_section_item ppf s_l)

and print_stateflow_section_item ppf = function
  | Stateflow_machine s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_machine";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_target s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_target";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_chart s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_chart";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_event s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_event";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_state s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_state";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_junction s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_junction";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_transition s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_transition";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_data s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_data";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"
  | Stateflow_instance s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_instance";
     print_stateflow_items ppf s; Format.fprintf ppf ")@]"

and print_stateflow_items =
  (fun ppf s_l -> Lib_print.print_List print_stateflow_item ppf s_l)

and print_stateflow_item ppf = function
  | Stateflow_binding b ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_binding";
     print_binding ppf b; Format.fprintf ppf ")@]"
  | Stateflow_trigger i ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_trigger"; print_ident ppf i;
     Format.fprintf ppf ")@]"
  | Stateflow_chart_ref n ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_chart_ref";
     print_natural ppf n; Format.fprintf ppf ")@]"
  | Stateflow_machine_ref s ->
     Format.fprintf ppf "@[<1>(%s@ " "Stateflow_machine_ref";
     print_simple_value ppf s; Format.fprintf ppf ")@]"
;;

let rec print_block_interface_parameters =
  (fun ppf b_l ->
    Lib_print.print_List print_block_interface_parameter ppf b_l)

and print_block_interface_parameter =
  (fun ppf b_i ->
    print_ident_binding print_block_interface_parameter_type ppf b_i)
;;

let rec print_block_interface ppf = function
  {
    block_interface_type = b;
    block_interface_source_type = b0;
    block_interface_source_block = b1;
    block_interface_ports_description = b2;
    block_interface_parameters = b3;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>block_interface_type =@ ";
    print_block_type ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_interface_source_type =@ ";
    print_block_source_type ppf b0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_interface_source_block =@ ";
    print_block_source_block ppf b1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_interface_ports_description =@ ";
    print_block_ports_description ppf b2; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_interface_parameters =@ ";
    print_block_interface_parameters ppf b3; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"

and print_interface_section_item ppf = function
  | Block_interfaces b_l ->
     Format.fprintf ppf "@[<1>(%s@ " "Block_interfaces";
     Lib_print.print_List print_block_interface ppf b_l;
     Format.fprintf ppf ")@]"

and print_interface_section =
  (fun ppf i -> print_interface_section_item ppf i)
;;

let rec print_implementation_section_item ppf = function
  | Implementation_library m ->
     Format.fprintf ppf "@[<1>(%s@ " "Implementation_library";
     print_model_section ppf m; Format.fprintf ppf ")@]"
  | Implementation_matdata m ->
     Format.fprintf ppf "@[<1>(%s@ " "Implementation_matdata";
     print_matdata_section ppf m; Format.fprintf ppf ")@]"
  | Implementation_model m ->
     Format.fprintf ppf "@[<1>(%s@ " "Implementation_model";
     print_model_section ppf m; Format.fprintf ppf ")@]"
  | Implementation_stateflow s ->
     Format.fprintf ppf "@[<1>(%s@ " "Implementation_stateflow";
     print_stateflow_section ppf s; Format.fprintf ppf ")@]"

and print_implementation_section =
  (fun ppf i_l ->
    Lib_print.print_List print_implementation_section_item ppf i_l)
;;

let rec print_mdl_file ppf = function
  | Implementation i ->
     Format.fprintf ppf "@[<1>(%s@ " "Implementation";
     print_implementation_section ppf i; Format.fprintf ppf ")@]"
  | Interface i ->
     Format.fprintf ppf "@[<1>(%s@ " "Interface";
     print_interface_section ppf i; Format.fprintf ppf ")@]"
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
