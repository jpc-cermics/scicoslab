(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Name_print;;

open Ident_print;;

open Binding_print;;

open Mdl_basics_print;;

open Mdl_block_types_print;;

let print_ast_node pp_a ppf = function
  | { Mdl_ast.ast_loc = l_t; Mdl_ast.ast_desc = a; } ->
    Format.fprintf ppf "%,@[<1>{@,"; Format.fprintf ppf "%,@[<1>ast_loc =@ ";
    Location_print.print_t ppf l_t; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ast_desc =@ "; pp_a ppf a;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let print_model_name ppf = function | n_n -> Name_print.print_name ppf n_n

and print_interface_name ppf = function
  | m_i -> Mdl_configuration_print.print_interface_name ppf m_i

and print_prop_name ppf = function | n -> print_name ppf n

and print_class_name ppf = function | n -> print_name ppf n

and print_object_name ppf = function | n -> print_name ppf n

and print_block_name ppf = function | n -> print_name ppf n

and print_block_source_block ppf = function
  | n_p -> Name_print.print_path ppf n_p

and print_block_source_type ppf = function | n -> print_name ppf n

and print_line_name ppf = function | n -> print_name ppf n

and print_config_name ppf = function | n -> print_name ppf n

and print_backupclass_name ppf = function | n -> print_name ppf n

and print_system_name ppf = function | n -> print_name ppf n

and print_array_name ppf = function | n -> print_name ppf n

and print_annotation_name ppf = function | n -> print_name ppf n

and print_ui_name ppf = function | n -> print_name ppf n

and print_matstruct_name ppf = function | n -> print_name ppf n
;;

let print_tag ppf = function | n -> print_name ppf n

and print_mirror ppf = function | b -> Lib_print.print_bool ppf b
;;

let print_line_type ppf = function
  | Mdl_ast.Connection -> Format.fprintf ppf "%s" "Connection"

and print_connect_type ppf = function
  | Mdl_ast.Dest_src -> Format.fprintf ppf "%s" "Dest_src"
  | Mdl_ast.Dest_dest -> Format.fprintf ppf "%s" "Dest_dest"
  | Mdl_ast.Src_dest -> Format.fprintf ppf "%s" "Src_dest"
  | Mdl_ast.Src_src -> Format.fprintf ppf "%s" "Src_src"

and print_array_type ppf = function
  | Mdl_ast.Struct -> Format.fprintf ppf "%s" "Struct"
  | Mdl_ast.Cell -> Format.fprintf ppf "%s" "Cell"
  | Mdl_ast.Handle -> Format.fprintf ppf "%s" "Handle"
  | Mdl_ast.Array_type s ->
    Format.fprintf ppf "@[<1>%s@ " "Array_type";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"

and print_object_type ppf = function | n -> print_name ppf n

and print_matstruct_type ppf = function | n -> print_name ppf n
;;

let print_naturals ppf = function
  | m_n_l -> Lib_print.print_List Mdl_basics_print.print_natural ppf m_n_l
;;

let print_file_name ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_mdl_string ppf = function
  | (s, s_l) ->
    Format.fprintf ppf "%,@[<1>(@,"; Lib_print.print_quoted_string ppf s;
    Format.fprintf ppf "%,,@ ";
    Lib_print.print_List Lib_print.print_quoted_string ppf s_l;
    Format.fprintf ppf "%,@,)@]"
;;

let print_integer_matrix ppf = function
  | i_a_a ->
    Lib_print.print_Array (Lib_print.print_Array Lib_print.print_quoted_int)
     ppf i_a_a
;;

let print_object_id ppf = function | n -> print_natural ppf n
;;

let print_zorder ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let rec print_simple_values ppf = function
  | s_l -> Lib_print.print_List print_simple_value ppf s_l

and print_simple_value ppf = function
  | Mdl_ast.Bool b ->
    Format.fprintf ppf "@[<1>%s@ " "Bool"; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Float s ->
    Format.fprintf ppf "@[<1>%s@ " "Float";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Int s ->
    Format.fprintf ppf "@[<1>%s@ " "Int";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.String s ->
    Format.fprintf ppf "@[<1>%s@ " "String";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Mdl_string m ->
    Format.fprintf ppf "@[<1>%s@ " "Mdl_string"; print_mdl_string ppf m;
    Format.fprintf ppf "%,@]"
;;

let print_simple_binding ppf = function
  | s_b_i -> Binding_print.print_ident_binding print_simple_value ppf s_b_i
;;

let rec print_model_values ppf = function
  | m_l -> Lib_print.print_List print_model_value ppf m_l

and print_model_value ppf = function
  | Mdl_ast.Value_simple s ->
    Format.fprintf ppf "@[<1>%s@ " "Value_simple"; print_simple_value ppf s;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Value_ident i ->
    Format.fprintf ppf "@[<1>%s@ " "Value_ident"; print_ident ppf i;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Value_vector s ->
    Format.fprintf ppf "@[<1>%s@ " "Value_vector"; print_simple_values ppf s;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Value_matrix m ->
    Format.fprintf ppf "@[<1>%s@ " "Value_matrix"; print_model_values ppf m;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Value_bindings b ->
    Format.fprintf ppf "@[<1>%s@ " "Value_bindings"; print_bindings ppf b;
    Format.fprintf ppf "%,@]"

and print_bindings ppf = function
  | b_l -> Lib_print.print_List print_binding ppf b_l

and print_binding ppf = function
  | m_b_i -> Binding_print.print_ident_binding print_model_value ppf m_b_i
;;

let rec print_poly_annotation_graphical_default pp_font_and_color ppf =
  function
  | Mdl_ast.Font_and_color f ->
    Format.fprintf ppf "@[<1>%s@ " "Font_and_color"; pp_font_and_color ppf f;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Horizontal_alignment h ->
    Format.fprintf ppf "@[<1>%s@ " "Horizontal_alignment";
    print_horizontal_alignment ppf h; Format.fprintf ppf "%,@]"
  | Mdl_ast.Vertical_alignment v ->
    Format.fprintf ppf "@[<1>%s@ " "Vertical_alignment";
    print_vertical_alignment ppf v; Format.fprintf ppf "%,@]"
  | Mdl_ast.Text_as_click_cb b ->
    Format.fprintf ppf "@[<1>%s@ " "Text_as_click_cb";
    Lib_print.print_bool ppf b; Format.fprintf ppf "%,@]"
  | Mdl_ast.Click_fcn s ->
    Format.fprintf ppf "@[<1>%s@ " "Click_fcn";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Tex_mode b ->
    Format.fprintf ppf "@[<1>%s@ " "Tex_mode"; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Interpreter s ->
    Format.fprintf ppf "@[<1>%s@ " "Interpreter";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"

and print_horizontal_alignment ppf = function
  | Mdl_ast.Alignment_Center -> Format.fprintf ppf "%s" "Alignment_Center"
  | Mdl_ast.Alignment_Left -> Format.fprintf ppf "%s" "Alignment_Left"
  | Mdl_ast.Alignment_Right -> Format.fprintf ppf "%s" "Alignment_Right"

and print_vertical_alignment ppf = function
  | Mdl_ast.Alignment_Top -> Format.fprintf ppf "%s" "Alignment_Top"
  | Mdl_ast.Alignment_Middle -> Format.fprintf ppf "%s" "Alignment_Middle"
  | Mdl_ast.Alignment_Bottom -> Format.fprintf ppf "%s" "Alignment_Bottom"
;;

let rec print_font_items ppf = function
  | f_l -> Lib_print.print_List print_font_item ppf f_l

and print_font_item ppf = function
  | Mdl_ast.Font_angle s ->
    Format.fprintf ppf "@[<1>%s@ " "Font_angle";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Font_name f ->
    Format.fprintf ppf "@[<1>%s@ " "Font_name"; print_font_name ppf f;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Font_size n ->
    Format.fprintf ppf "@[<1>%s@ " "Font_size"; print_natural ppf n;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Font_weight s ->
    Format.fprintf ppf "@[<1>%s@ " "Font_weight";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
;;

let rec print_font_and_color ppf = function
  | Mdl_ast.Background c ->
    Format.fprintf ppf "@[<1>%s@ " "Background"; print_color ppf c;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Drop_shadow b ->
    Format.fprintf ppf "@[<1>%s@ " "Drop_shadow"; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Font_item f ->
    Format.fprintf ppf "@[<1>%s@ " "Font_item"; print_font_item ppf f;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Foreground c ->
    Format.fprintf ppf "@[<1>%s@ " "Foreground"; print_color ppf c;
    Format.fprintf ppf "%,@]"

and print_color ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let rec print_block_graphical_defaults ppf = function
  | b_l -> Lib_print.print_List print_block_graphical_default ppf b_l

and print_block_graphical_default ppf = function
  | Mdl_ast.Block_mirror m ->
    Format.fprintf ppf "@[<1>%s@ " "Block_mirror"; print_mirror ppf m;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_name_placement s ->
    Format.fprintf ppf "@[<1>%s@ " "Block_name_placement";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_orientation s ->
    Format.fprintf ppf "@[<1>%s@ " "Block_orientation";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_rotation n ->
    Format.fprintf ppf "@[<1>%s@ " "Block_rotation"; print_natural ppf n;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_show_name b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_show_name";
    Lib_print.print_bool ppf b; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_zorder z ->
    Format.fprintf ppf "@[<1>%s@ " "Block_zorder"; print_zorder ppf z;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_font_and_color f ->
    Format.fprintf ppf "@[<1>%s@ " "Block_font_and_color";
    print_font_and_color ppf f; Format.fprintf ppf "%,@]"
;;

let rec print_block_parameter_defaults_list ppf = function
  | b_l -> Lib_print.print_List print_block_parameter_defaults ppf b_l

and print_block_parameter_defaults ppf = function
  | { Mdl_ast.block_type = b; Mdl_ast.parameter_defaults = b0; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>block_type =@ "; print_block_type ppf b;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>parameter_defaults =@ ";
    print_bindings ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let rec print_line_graphical_defaults ppf = function
  | l_l -> Lib_print.print_List print_line_graphical_default ppf l_l

and print_line_graphical_default ppf = function
  | Mdl_ast.Line_font_item f ->
    Format.fprintf ppf "@[<1>%s@ " "Line_font_item"; print_font_item ppf f;
    Format.fprintf ppf "%,@]"
;;

let rec print_mask_graphical_defaults ppf = function
  | m_l -> Lib_print.print_List print_mask_graphical_default ppf m_l

and print_mask_graphical_default ppf = function | b -> print_binding ppf b

and print_mask_parameter_defaults ppf = function
  | m_l -> Lib_print.print_List print_mask_parameter_default ppf m_l

and print_mask_parameter_default ppf = function | b -> print_binding ppf b
;;

let rec print_annotation_graphical_defaults ppf = function
  | a_l -> Lib_print.print_List print_annotation_graphical_default ppf a_l

and print_annotation_graphical_default ppf = function
  | f_p ->
    print_poly_annotation_graphical_default print_font_and_color ppf f_p
;;

let rec print_lines ppf = function
  | l_l -> Lib_print.print_List print_line ppf l_l

and print_line ppf = function
  | Mdl_ast.Line l ->
    Format.fprintf ppf "@[<1>%s@ " "Line"; print_line_items ppf l;
    Format.fprintf ppf "%,@]"

and print_line_items ppf = function
  | l_l -> Lib_print.print_List print_line_item ppf l_l

and print_line_item ppf = function
  | Mdl_ast.Line_name l ->
    Format.fprintf ppf "@[<1>%s@ " "Line_name"; print_line_name ppf l;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Line_type l ->
    Format.fprintf ppf "@[<1>%s@ " "Line_type"; print_line_type ppf l;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Line_labels l ->
    Format.fprintf ppf "@[<1>%s@ " "Line_labels"; print_labels ppf l;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Line_points p ->
    Format.fprintf ppf "@[<1>%s@ " "Line_points"; print_points ppf p;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Line_source s ->
    Format.fprintf ppf "@[<1>%s@ " "Line_source"; print_source ppf s;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Line_target t ->
    Format.fprintf ppf "@[<1>%s@ " "Line_target"; print_target ppf t;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Line_graphical_default l ->
    Format.fprintf ppf "@[<1>%s@ " "Line_graphical_default";
    print_line_graphical_default ppf l; Format.fprintf ppf "%,@]"

and print_source ppf = function
  | Mdl_ast.Source c ->
    Format.fprintf ppf "@[<1>%s@ " "Source"; print_connector ppf c;
    Format.fprintf ppf "%,@]"

and print_target ppf = function
  | Mdl_ast.Target_destination d ->
    Format.fprintf ppf "@[<1>%s@ " "Target_destination";
    print_destination ppf d; Format.fprintf ppf "%,@]"
  | Mdl_ast.Target_branch b ->
    Format.fprintf ppf "@[<1>%s@ " "Target_branch"; print_branch ppf b;
    Format.fprintf ppf "%,@]"

and print_connector ppf = function
  | { Mdl_ast.connector_block = b; Mdl_ast.connector_port = p; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>connector_block =@ "; print_block_name ppf b;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>connector_port =@ "; print_port_value ppf p;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_port_value ppf = function
  | Mdl_ast.Port_trigger -> Format.fprintf ppf "%s" "Port_trigger"
  | Mdl_ast.Port_enable -> Format.fprintf ppf "%s" "Port_enable"
  | Mdl_ast.Port_state -> Format.fprintf ppf "%s" "Port_state"
  | Mdl_ast.Port_number n ->
    Format.fprintf ppf "@[<1>%s@ " "Port_number"; print_natural ppf n;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Port_ident i ->
    Format.fprintf ppf "@[<1>%s@ " "Port_ident"; print_ident ppf i;
    Format.fprintf ppf "%,@]"

and print_destination ppf = function
  | Mdl_ast.Destination c ->
    Format.fprintf ppf "@[<1>%s@ " "Destination"; print_connector ppf c;
    Format.fprintf ppf "%,@]"

and print_branch ppf = function
  | Mdl_ast.Branch b ->
    Format.fprintf ppf "@[<1>%s@ " "Branch"; print_branch_items ppf b;
    Format.fprintf ppf "%,@]"

and print_branch_items ppf = function
  | b_l -> Lib_print.print_List print_branch_item ppf b_l

and print_branch_item ppf = function
  | Mdl_ast.Branch_type c ->
    Format.fprintf ppf "@[<1>%s@ " "Branch_type"; print_connect_type ppf c;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Branch_labels l ->
    Format.fprintf ppf "@[<1>%s@ " "Branch_labels"; print_labels ppf l;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Branch_points p ->
    Format.fprintf ppf "@[<1>%s@ " "Branch_points"; print_points ppf p;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Branch_source s ->
    Format.fprintf ppf "@[<1>%s@ " "Branch_source"; print_source ppf s;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Branch_target t ->
    Format.fprintf ppf "@[<1>%s@ " "Branch_target"; print_target ppf t;
    Format.fprintf ppf "%,@]"

and print_points ppf = function | i -> print_integer_matrix ppf i

and print_labels ppf = function | i -> print_integer_matrix ppf i
;;

let rec print_annotations ppf = function
  | a_l -> Lib_print.print_List print_annotation ppf a_l

and print_annotation ppf = function
  | Mdl_ast.Annotation a ->
    Format.fprintf ppf "@[<1>%s@ " "Annotation";
    print_annotation_items ppf a; Format.fprintf ppf "%,@]"

and print_annotation_items ppf = function
  | a_l -> Lib_print.print_List print_annotation_item ppf a_l

and print_annotation_item ppf = function
  | Mdl_ast.Annotation_name n ->
    Format.fprintf ppf "@[<1>%s@ " "Annotation_name"; print_name ppf n;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Annotation_sid b ->
    Format.fprintf ppf "@[<1>%s@ " "Annotation_sid"; print_block_sid ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Annotation_tag s ->
    Format.fprintf ppf "@[<1>%s@ " "Annotation_tag";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Annotation_position p ->
    Format.fprintf ppf "@[<1>%s@ " "Annotation_position";
    print_position ppf p; Format.fprintf ppf "%,@]"
  | Mdl_ast.Annotation_zorder z ->
    Format.fprintf ppf "@[<1>%s@ " "Annotation_zorder"; print_zorder ppf z;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Annotation_graphical_default a ->
    Format.fprintf ppf "@[<1>%s@ " "Annotation_graphical_default";
    print_annotation_graphical_default ppf a; Format.fprintf ppf "%,@]"

and print_block_sid ppf = function
  | Mdl_ast.Sid_natural n ->
    Format.fprintf ppf "@[<1>%s@ " "Sid_natural"; print_natural ppf n;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Sid_string s ->
    Format.fprintf ppf "@[<1>%s@ " "Sid_string";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"

and print_position ppf = function | n -> print_naturals ppf n
;;

let rec print_array_description ppf = function
  | {
      Mdl_ast.array_type = a;
      Mdl_ast.array_dimension = d;
      Mdl_ast.array_bindings = a0;
      Mdl_ast.array_propname = p;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>array_type =@ "; print_array_type ppf a;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>array_dimension =@ "; print_dimension ppf d;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>array_bindings =@ "; print_array_items ppf a0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>array_propname =@ "; print_prop_name ppf p;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_dimension ppf = function | s -> print_simple_value ppf s

and print_array_items ppf = function
  | a_l -> Lib_print.print_List print_array_item ppf a_l

and print_array_item ppf = function
  | Mdl_ast.Array_name a ->
    Format.fprintf ppf "@[<1>%s@ " "Array_name"; print_array_name ppf a;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Array_sub_array a ->
    Format.fprintf ppf "@[<1>%s@ " "Array_sub_array";
    print_array_description ppf a; Format.fprintf ppf "%,@]"
  | Mdl_ast.Array_custom_property a ->
    Format.fprintf ppf "@[<1>%s@ " "Array_custom_property";
    print_array_custom_property ppf a; Format.fprintf ppf "%,@]"
  | Mdl_ast.Array_matstruct m ->
    Format.fprintf ppf "@[<1>%s@ " "Array_matstruct";
    print_matstruct_items ppf m; Format.fprintf ppf "%,@]"
  | Mdl_ast.Array_object o ->
    Format.fprintf ppf "@[<1>%s@ " "Array_object";
    print_object_description ppf o; Format.fprintf ppf "%,@]"
  | Mdl_ast.Array_vendor_binding v ->
    Format.fprintf ppf "@[<1>%s@ " "Array_vendor_binding";
    print_vendor_binding ppf v; Format.fprintf ppf "%,@]"
  | Mdl_ast.Array_vendor_configset (v, v0) ->
    Format.fprintf ppf "@[<1>%s@ " "Array_vendor_configset";
    Format.fprintf ppf "%,@[<1>(@,"; print_vendor_name ppf v;
    Format.fprintf ppf "%,,@ "; print_vendor_items ppf v0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mdl_ast.Array_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Array_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"

and print_vendor_binding ppf = function
  | {
      Mdl_ast.vendor_name = v;
      Mdl_ast.config_name = c;
      Mdl_ast.vendor_items = v0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>vendor_name =@ "; print_vendor_name ppf v;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>config_name =@ "; print_config_name ppf c;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>vendor_items =@ "; print_vendor_items ppf v0;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_vendor_items ppf = function
  | v_l -> Lib_print.print_List print_vendor_item ppf v_l

and print_vendor_item ppf = function
  | Mdl_ast.Vendor_object_id o ->
    Format.fprintf ppf "@[<1>%s@ " "Vendor_object_id"; print_object_id ppf o;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Vendor_classname c ->
    Format.fprintf ppf "@[<1>%s@ " "Vendor_classname";
    print_class_name ppf c; Format.fprintf ppf "%,@]"
  | Mdl_ast.Vendor_backupclass b ->
    Format.fprintf ppf "@[<1>%s@ " "Vendor_backupclass";
    print_backupclass_name ppf b; Format.fprintf ppf "%,@]"
  | Mdl_ast.Vendor_propname p ->
    Format.fprintf ppf "@[<1>%s@ " "Vendor_propname"; print_prop_name ppf p;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Vendor_binding a ->
    Format.fprintf ppf "@[<1>%s@ " "Vendor_binding"; print_array_item ppf a;
    Format.fprintf ppf "%,@]"

and print_vendor_name ppf = function
  | Mdl_ast.Simulink -> Format.fprintf ppf "%s" "Simulink"
  | Mdl_ast.Scicos -> Format.fprintf ppf "%s" "Scicos"
  | Mdl_ast.Ui u ->
    Format.fprintf ppf "@[<1>%s@ " "Ui"; print_ui_name ppf u;
    Format.fprintf ppf "%,@]"

and print_array_custom_property ppf = function
  | {
      Mdl_ast.custom_property_type = b;
      Mdl_ast.custom_property_enum_str_pairs = e;
      Mdl_ast.custom_property_name = p;
      Mdl_ast.custom_property_value = s;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>custom_property_type =@ ";
    print_block_interface_parameter_type ppf b; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>custom_property_enum_str_pairs =@ ";
    print_enum_string_pairs ppf e; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>custom_property_name =@ ";
    print_prop_name ppf p; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>custom_property_value =@ ";
    print_simple_value ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_matstruct_items ppf = function
  | m_l -> Lib_print.print_List print_matstruct_item ppf m_l

and print_matstruct_item ppf = function
  | Mdl_ast.Matstruct_type m ->
    Format.fprintf ppf "@[<1>%s@ " "Matstruct_type";
    print_matstruct_type ppf m; Format.fprintf ppf "%,@]"
  | Mdl_ast.Matstruct_name m ->
    Format.fprintf ppf "@[<1>%s@ " "Matstruct_name";
    print_matstruct_name ppf m; Format.fprintf ppf "%,@]"
  | Mdl_ast.Matstruct_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Matstruct_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"

and print_block_interface_parameter_type ppf = function
  | s -> Lib_print.print_quoted_string ppf s

and print_enum_string_pairs ppf = function
  | e_l -> Lib_print.print_List print_enum_string_pair ppf e_l

and print_enum_string_pair ppf = function
  | (s, n) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_simple_value ppf s;
    Format.fprintf ppf "%,,@ "; print_name ppf n;
    Format.fprintf ppf "%,@,)@]"

and print_object_description ppf = function
  | {
      Mdl_ast.object_id = o;
      Mdl_ast.object_classname = c_o;
      Mdl_ast.object_propname = p_o;
      Mdl_ast.object_items = o0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>object_id =@ "; print_object_id ppf o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>object_classname =@ ";
    Lib_print.print_Option print_class_name ppf c_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>object_propname =@ ";
    Lib_print.print_Option print_prop_name ppf p_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>object_items =@ "; print_object_items ppf o0;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_object_items ppf = function
  | o_l -> Lib_print.print_List print_object_item ppf o_l

and print_object_item ppf = function
  | Mdl_ast.Object_type o ->
    Format.fprintf ppf "@[<1>%s@ " "Object_type"; print_object_type ppf o;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Object_name o ->
    Format.fprintf ppf "@[<1>%s@ " "Object_name"; print_object_name ppf o;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Object_vendor_binding v ->
    Format.fprintf ppf "@[<1>%s@ " "Object_vendor_binding";
    print_vendor_item ppf v; Format.fprintf ppf "%,@]"
  | Mdl_ast.Object_array a ->
    Format.fprintf ppf "@[<1>%s@ " "Object_array";
    print_array_description ppf a; Format.fprintf ppf "%,@]"
  | Mdl_ast.Object_item o ->
    Format.fprintf ppf "@[<1>%s@ " "Object_item";
    print_object_description ppf o; Format.fprintf ppf "%,@]"
  | Mdl_ast.Object_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Object_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"
;;

let rec print_blocks ppf = function
  | b_l -> Lib_print.print_List print_block ppf b_l

and print_block ppf = function
  | Mdl_ast.Block b ->
    Format.fprintf ppf "@[<1>%s@ " "Block"; print_block_items ppf b;
    Format.fprintf ppf "%,@]"

and print_block_items ppf = function
  | b_l -> Lib_print.print_List print_block_item ppf b_l

and print_block_item ppf = function
  | Mdl_ast.Block_type b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_type"; print_block_type ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_name b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_name"; print_block_name ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_source_block b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_source_block";
    print_block_source_block ppf b; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_source_type b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_source_type";
    print_block_source_type ppf b; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_port b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_port"; print_block_port ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_ports_description b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_ports_description";
    print_block_ports_description ppf b; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_position p ->
    Format.fprintf ppf "@[<1>%s@ " "Block_position"; print_position ppf p;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_tag s ->
    Format.fprintf ppf "@[<1>%s@ " "Block_tag"; print_simple_value ppf s;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_sid b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_sid"; print_block_sid ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_state s ->
    Format.fprintf ppf "@[<1>%s@ " "Block_state"; print_simple_value ppf s;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_array a ->
    Format.fprintf ppf "@[<1>%s@ " "Block_array";
    print_array_description ppf a; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_object o ->
    Format.fprintf ppf "@[<1>%s@ " "Block_object";
    print_object_description ppf o; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_system s ->
    Format.fprintf ppf "@[<1>%s@ " "Block_system";
    print_system_section ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_graphical_default b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_graphical_default";
    print_block_graphical_default ppf b; Format.fprintf ppf "%,@]"
  | Mdl_ast.Block_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Block_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"

and print_block_port ppf = function
  | {
      Mdl_ast.port_number = n;
      Mdl_ast.port_name = p;
      Mdl_ast.port_bindings = p0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>port_number =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>port_name =@ ";
    print_port_name ppf p; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>port_bindings =@ ";
    print_port_bindings ppf p0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_port_name ppf = function
  | n_o -> Lib_print.print_Option print_name ppf n_o

and print_port_bindings ppf = function
  | p_l -> Lib_print.print_List print_port_binding ppf p_l

and print_port_binding ppf = function
  | Mdl_ast.Port_array a ->
    Format.fprintf ppf "@[<1>%s@ " "Port_array";
    print_array_description ppf a; Format.fprintf ppf "%,@]"
  | Mdl_ast.Port_vendor_binding v ->
    Format.fprintf ppf "@[<1>%s@ " "Port_vendor_binding";
    print_vendor_binding ppf v; Format.fprintf ppf "%,@]"
  | Mdl_ast.Port_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Port_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"

and print_block_ports_description ppf = function | n -> print_naturals ppf n

and print_system_section ppf = function
  | {
      Mdl_ast.system_name = s;
      Mdl_ast.system_location = l;
      Mdl_ast.system_bindings = b;
      Mdl_ast.system_blocks = b0;
      Mdl_ast.system_lines = l0;
      Mdl_ast.system_annotations = a;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>system_name =@ "; print_system_name ppf s;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>system_location =@ "; print_location ppf l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>system_bindings =@ "; print_bindings ppf b;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>system_blocks =@ "; print_blocks ppf b0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>system_lines =@ "; print_lines ppf l0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>system_annotations =@ ";
    print_annotations ppf a; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_location ppf = function | n -> print_naturals ppf n
;;

let rec print_model_section ppf = function
  | {
      Mdl_ast.model_name = m;
      Mdl_ast.configuration_set_parameters = c;
      Mdl_ast.model_configurations = m0;
      Mdl_ast.model_configuration_set_section = m1;
      Mdl_ast.workspace_section = w;
      Mdl_ast.block_graphical_defaults_section = b;
      Mdl_ast.block_parameter_defaults_section = b_l;
      Mdl_ast.annotation_graphical_defaults_section = a;
      Mdl_ast.line_graphical_defaults_section = l;
      Mdl_ast.mask_graphical_defaults_section = m2;
      Mdl_ast.mask_parameter_defaults_section = m3;
      Mdl_ast.system_section = s;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>model_name =@ "; print_model_name ppf m;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>configuration_set_parameters =@ ";
    print_configuration_set_parameters ppf c; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>model_configurations =@ ";
    print_model_configurations ppf m0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>model_configuration_set_section =@ ";
    print_model_configuration_set_section ppf m1;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>workspace_section =@ ";
    print_workspace_section ppf w; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_graphical_defaults_section =@ ";
    print_block_graphical_defaults ppf b; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_parameter_defaults_section =@ ";
    Lib_print.print_List print_block_parameter_defaults ppf b_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>annotation_graphical_defaults_section =@ ";
    print_annotation_graphical_defaults ppf a; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>line_graphical_defaults_section =@ ";
    print_line_graphical_defaults ppf l; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mask_graphical_defaults_section =@ ";
    print_mask_graphical_defaults ppf m2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mask_parameter_defaults_section =@ ";
    print_mask_parameter_defaults ppf m3; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>system_section =@ ";
    print_system_section ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_configuration_set_parameters ppf = function
  | c_l -> Lib_print.print_List print_configuration_set_parameter ppf c_l

and print_configuration_set_parameter ppf = function
  | Mdl_ast.Configuration_graphical_interface g ->
    Format.fprintf ppf "@[<1>%s@ " "Configuration_graphical_interface";
    print_graphical_interface_items ppf g; Format.fprintf ppf "%,@]"
  | Mdl_ast.Configuration_object o ->
    Format.fprintf ppf "@[<1>%s@ " "Configuration_object";
    print_object_description ppf o; Format.fprintf ppf "%,@]"
  | Mdl_ast.Configuration_vendor_binding v ->
    Format.fprintf ppf "@[<1>%s@ " "Configuration_vendor_binding";
    print_vendor_binding ppf v; Format.fprintf ppf "%,@]"
  | Mdl_ast.Configuration_binding s ->
    Format.fprintf ppf "@[<1>%s@ " "Configuration_binding";
    print_simple_binding ppf s; Format.fprintf ppf "%,@]"

and print_graphical_interface_items ppf = function
  | g_l -> Lib_print.print_List print_graphical_interface_item ppf g_l

and print_graphical_interface_item ppf = function
  | Mdl_ast.Graphical_enableport i ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_enableport";
    print_io_port_binding_items ppf i; Format.fprintf ppf "%,@]"
  | Mdl_ast.Graphical_inport i ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_inport";
    print_io_port_binding_items ppf i; Format.fprintf ppf "%,@]"
  | Mdl_ast.Graphical_outport i ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_outport";
    print_io_port_binding_items ppf i; Format.fprintf ppf "%,@]"
  | Mdl_ast.Graphical_trigport i ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_trigport";
    print_io_port_binding_items ppf i; Format.fprintf ppf "%,@]"
  | Mdl_ast.Graphical_inport_number n ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_inport_number";
    print_natural ppf n; Format.fprintf ppf "%,@]"
  | Mdl_ast.Graphical_outport_number n ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_outport_number";
    print_natural ppf n; Format.fprintf ppf "%,@]"
  | Mdl_ast.Graphical_trigport_number n ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_trigport_number";
    print_natural ppf n; Format.fprintf ppf "%,@]"
  | Mdl_ast.Graphical_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Graphical_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"

and print_io_port_binding_items ppf = function
  | i_l -> Lib_print.print_List print_io_port_binding_item ppf i_l

and print_io_port_binding_item ppf = function
  | Mdl_ast.Io_port_name n ->
    Format.fprintf ppf "@[<1>%s@ " "Io_port_name"; print_name ppf n;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Io_port_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Io_port_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"

and print_model_configurations ppf = function
  | a_l -> Lib_print.print_List print_array_description ppf a_l

and print_model_configuration_set_section ppf = function
  | c_o -> Lib_print.print_Option print_configuration_set ppf c_o

and print_configuration_set ppf = function
  | {
      Mdl_ast.configuration_vendor = v;
      Mdl_ast.configuration_name = c;
      Mdl_ast.configuration_propname = p;
      Mdl_ast.configuration_object_id = n;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>configuration_vendor =@ ";
    print_vendor_name ppf v; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>configuration_name =@ ";
    print_config_name ppf c; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>configuration_propname =@ ";
    print_prop_name ppf p; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>configuration_object_id =@ ";
    print_natural ppf n; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_workspace_section ppf = function
  | w_o -> Lib_print.print_Option print_workspace_section_items ppf w_o

and print_workspace_section_items ppf = function
  | w_l -> Lib_print.print_List print_workspace_section_item ppf w_l

and print_workspace_section_item ppf = function
  | Mdl_ast.Wsdatasource_item s ->
    Format.fprintf ppf "@[<1>%s@ " "Wsdatasource_item";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Wsmatfilename_item p_f ->
    Format.fprintf ppf "@[<1>%s@ " "Wsmatfilename_item";
    Path_print.print_file_name ppf p_f; Format.fprintf ppf "%,@]"
  | Mdl_ast.Wssourcefilename_item p_f ->
    Format.fprintf ppf "@[<1>%s@ " "Wssourcefilename_item";
    Path_print.print_file_name ppf p_f; Format.fprintf ppf "%,@]"
  | Mdl_ast.Wsmcode_item s ->
    Format.fprintf ppf "@[<1>%s@ " "Wsmcode_item"; print_simple_value ppf s;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Wssimulinkfiledata_item p_f ->
    Format.fprintf ppf "@[<1>%s@ " "Wssimulinkfiledata_item";
    Path_print.print_file_name ppf p_f; Format.fprintf ppf "%,@]"
;;

let rec print_matdata_section ppf = function
  | m -> print_matdata_section_item ppf m

and print_matdata_section_item ppf = function
  | { Mdl_ast.matdata_num_records = n; Mdl_ast.matdata_records = m; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>matdata_num_records =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>matdata_records =@ ";
    print_matdata_records ppf m; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_matdata_records ppf = function
  | m_l -> Lib_print.print_List print_matdata_record ppf m_l

and print_matdata_record ppf = function
  | { Mdl_ast.matdata_record_tag = t; Mdl_ast.matdata_record_data = s; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>matdata_record_tag =@ "; print_tag ppf t;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>matdata_record_data =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let rec print_stateflow_section ppf = function
  | s -> print_stateflow_section_items ppf s

and print_stateflow_section_items ppf = function
  | s_l -> Lib_print.print_List print_stateflow_section_item ppf s_l

and print_stateflow_section_item ppf = function
  | Mdl_ast.Stateflow_machine s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_machine";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_target s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_target";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_chart s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_chart";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_event s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_event";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_state s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_state";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_junction s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_junction";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_transition s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_transition";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_data s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_data";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_instance s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_instance";
    print_stateflow_items ppf s; Format.fprintf ppf "%,@]"

and print_stateflow_items ppf = function
  | s_l -> Lib_print.print_List print_stateflow_item ppf s_l

and print_stateflow_item ppf = function
  | Mdl_ast.Stateflow_trigger i ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_trigger"; print_ident ppf i;
    Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_chart_ref n ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_chart_ref";
    print_natural ppf n; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_machine_ref s ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_machine_ref";
    print_simple_value ppf s; Format.fprintf ppf "%,@]"
  | Mdl_ast.Stateflow_binding b ->
    Format.fprintf ppf "@[<1>%s@ " "Stateflow_binding"; print_binding ppf b;
    Format.fprintf ppf "%,@]"
;;

let rec print_block_interface_parameters ppf = function
  | b_l -> Lib_print.print_List print_block_interface_parameter ppf b_l

and print_block_interface_parameter ppf = function
  | b_i -> print_ident_binding print_block_interface_parameter_type ppf b_i
;;

let print_block_interface ppf = function
  | {
      Mdl_ast.block_interface_type = b;
      Mdl_ast.block_interface_source_type = b_o;
      Mdl_ast.block_interface_source_block = b_o0;
      Mdl_ast.block_interface_ports_description = b0;
      Mdl_ast.block_interface_parameters = b1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>block_interface_type =@ ";
    print_block_type ppf b; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_interface_source_type =@ ";
    Lib_print.print_Option print_block_source_type ppf b_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_interface_source_block =@ ";
    Lib_print.print_Option print_block_source_block ppf b_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_interface_ports_description =@ ";
    print_block_ports_description ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_interface_parameters =@ ";
    print_block_interface_parameters ppf b1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let print_interface_section ppf = function
  | { Mdl_ast.interface_name = i; Mdl_ast.block_interfaces = b_l; } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>interface_name =@ ";
    print_interface_name ppf i; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_interfaces =@ ";
    Lib_print.print_List print_block_interface ppf b_l;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let rec print_implementation_section ppf = function
  | i_l -> Lib_print.print_List print_implementation_section_item ppf i_l

and print_implementation_section_item ppf = function
  | Mdl_ast.Implementation_library m ->
    Format.fprintf ppf "@[<1>%s@ " "Implementation_library";
    print_model_section ppf m; Format.fprintf ppf "%,@]"
  | Mdl_ast.Implementation_matdata m ->
    Format.fprintf ppf "@[<1>%s@ " "Implementation_matdata";
    print_matdata_section ppf m; Format.fprintf ppf "%,@]"
  | Mdl_ast.Implementation_model m ->
    Format.fprintf ppf "@[<1>%s@ " "Implementation_model";
    print_model_section ppf m; Format.fprintf ppf "%,@]"
  | Mdl_ast.Implementation_stateflow s ->
    Format.fprintf ppf "@[<1>%s@ " "Implementation_stateflow";
    print_stateflow_section ppf s; Format.fprintf ppf "%,@]"
;;

let print_simulink_file_contents ppf = function
  | Mdl_ast.Implementation i ->
    Format.fprintf ppf "@[<1>%s@ " "Implementation";
    print_implementation_section ppf i; Format.fprintf ppf "%,@]"
  | Mdl_ast.Interface i ->
    Format.fprintf ppf "@[<1>%s@ " "Interface";
    print_interface_section ppf i; Format.fprintf ppf "%,@]"
;;

let print_simulink_file ppf = function
  | (p_e, s) ->
    Format.fprintf ppf "%,@[<1>(@,";
    Path_print.print_explicit_file_name ppf p_e; Format.fprintf ppf "%,,@ ";
    print_simulink_file_contents ppf s; Format.fprintf ppf "%,@,)@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
