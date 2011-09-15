open Mdl_basics_print;;
open Hash_table;;
open Mdl_block_types_print;;
open Mdl_ast;;
(* Camlpp generated file *)

open Lib_pp;;
open Format;;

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

open Ident;;

open Mdl_basics;;

open Mdl_block_types;;

let rec print_ast_node pr_a = function
  {ast_loc = l_t; ast_desc = a; } ->
    printf "@[<1>{"; printf "@[<1>ast_loc =@ "; Location_print.print_t l_t;
    printf ";@]@ "; printf "@[<1>ast_desc =@ "; pr_a a; printf ";@]@ ";
    printf "@,}@]";;

(*
type name = Name.name ast_node
and path = Name.path ast_node
;;
*)
let rec print_model_name = (function n -> print_name n)

and print_prop_name = (function n -> print_name n)

and print_block_name = (function n -> print_name n)

and print_block_source_block = (function p -> print_path p)

and print_block_source_type = (function n -> print_name n)

and print_line_name = (function n -> print_name n)

and print_config_name = (function n -> print_name n)

and print_backupclass_name = (function n -> print_name n)

and print_system_name = (function n -> print_name n)

and print_array_name = (function n -> print_name n)

and print_annotation_name = (function n -> print_name n)

and print_ui_name = (function n -> print_name n);;

let rec print_tag = (function n -> print_name n)

and print_mirror = (function b -> print_bool b);;

let rec print_line_type = function  | Connection -> printf "Connection"

and print_connect_type = function
  | Dest_src -> printf "Dest_src" | Dest_dest -> printf "Dest_dest"
  | Src_dest -> printf "Src_dest" | Src_src -> printf "Src_src"

and print_array_type = function
  | Struct -> printf "Struct" | Cell -> printf "Cell"
  | Handle -> printf "Handle";;

let rec print_block_interface_parameter_type =
  (function s -> print_quoted_string s);;

(* in fact i > 0 *)
let rec print_natural = (function i -> print_quoted_int i);;

let rec print_file_name = (function s -> print_quoted_string s);;

let rec print_mdl_string =
  (function (s, l_s) ->
    printf "@[<1>("; print_quoted_string s; printf ",@ ";
    print_list (print_quoted_string) l_s; printf ")@]");;

let rec print_integer_matrix =
  (function a_a_i -> print_array (print_array (print_quoted_int)) a_a_i);;

(* Polymorphic [ident_binding] type constructor is defined in
  module basics/[Mdl_basics] *)
let rec print_binding =
  (function i_m -> print_ident_binding (print_model_value) i_m)

and print_simple_binding =
  (function i_s -> print_ident_binding (print_simple_value) i_s)

and print_model_value = function
  | Value_simple s ->
     printf "@[<1>(%s@ " "Value_simple"; print_simple_value s; printf ")@]"
  | Value_ident i ->
     printf "@[<1>(%s@ " "Value_ident"; print_ident i; printf ")@]"
  | Value_bindings b ->
     printf "@[<1>(%s@ " "Value_bindings"; print_bindings b; printf ")@]"
  | Value_vector s ->
     printf "@[<1>(%s@ " "Value_vector"; print_simple_values s; printf ")@]"
  | Value_array m ->
     printf "@[<1>(%s@ " "Value_array"; print_model_values m; printf ")@]"

and print_simple_value = function
  | Bool b -> printf "@[<1>(%s@ " "Bool"; print_bool b; printf ")@]"
  | Float s ->
     printf "@[<1>(%s@ " "Float"; print_quoted_string s; printf ")@]"
  | Int s -> printf "@[<1>(%s@ " "Int"; print_quoted_string s; printf ")@]"
  | String s ->
     printf "@[<1>(%s@ " "String"; print_quoted_string s; printf ")@]"
  | Mdl_string m ->
     printf "@[<1>(%s@ " "Mdl_string"; print_mdl_string m; printf ")@]"

and print_block_sid = function
  | Sid_natural n ->
     printf "@[<1>(%s@ " "Sid_natural"; print_natural n; printf ")@]"
  | Sid_string s ->
     printf "@[<1>(%s@ " "Sid_string"; print_quoted_string s; printf ")@]"

and print_bindings = (function l_b -> print_list (print_binding) l_b)

and print_simple_values =
  (function l_s -> print_list (print_simple_value) l_s)

and print_model_values = (function l_m -> print_list (print_model_value) l_m);;

let rec print_poly_annotation_default pr_font_and_color = function
  | Horizontal_alignment h ->
     printf "@[<1>(%s@ " "Horizontal_alignment";
     print_horizontal_alignment h; printf ")@]"
  | Text_as_click_cb b ->
     printf "@[<1>(%s@ " "Text_as_click_cb"; print_bool b; printf ")@]"
  | Click_fcn s ->
     printf "@[<1>(%s@ " "Click_fcn"; print_quoted_string s; printf ")@]"
  | Tex_mode b -> printf "@[<1>(%s@ " "Tex_mode"; print_bool b; printf ")@]"
  | Vertical_alignment v ->
     printf "@[<1>(%s@ " "Vertical_alignment"; print_vertical_alignment v;
     printf ")@]"
  | Font_and_color f ->
     printf "@[<1>(%s@ " "Font_and_color"; pr_font_and_color f; printf ")@]"

and print_horizontal_alignment = function
  | Alignment_Center -> printf "Alignment_Center"
  | Alignment_Left -> printf "Alignment_Left"
  | Alignment_Right -> printf "Alignment_Right"

and print_vertical_alignment = function
  | Alignment_Top -> printf "Alignment_Top"
  | Alignment_Middle -> printf "Alignment_Middle"
  | Alignment_Bottom -> printf "Alignment_Bottom";;

let rec print_font_item = function
  | Font_angle s ->
     printf "@[<1>(%s@ " "Font_angle"; print_quoted_string s; printf ")@]"
  | Font_name f ->
     printf "@[<1>(%s@ " "Font_name"; print_font_name f; printf ")@]"
  | Font_size n ->
     printf "@[<1>(%s@ " "Font_size"; print_natural n; printf ")@]"
  | Font_weight s ->
     printf "@[<1>(%s@ " "Font_weight"; print_quoted_string s; printf ")@]"

and print_font_items = (function l_f -> print_list (print_font_item) l_f);;

let rec print_font_and_color = function
  | Background c ->
     printf "@[<1>(%s@ " "Background"; print_color c; printf ")@]"
  | Drop_shadow b ->
     printf "@[<1>(%s@ " "Drop_shadow"; print_bool b; printf ")@]"
  | Font_item f ->
     printf "@[<1>(%s@ " "Font_item"; print_font_item f; printf ")@]"
  | Foreground c ->
     printf "@[<1>(%s@ " "Foreground"; print_color c; printf ")@]"

and print_color = (function s -> print_quoted_string s);;

let rec print_block_default = function
  | Block_mirror m ->
     printf "@[<1>(%s@ " "Block_mirror"; print_mirror m; printf ")@]"
  | Block_name_placement s ->
     printf "@[<1>(%s@ " "Block_name_placement"; print_quoted_string s;
     printf ")@]"
  | Block_orientation s ->
     printf "@[<1>(%s@ " "Block_orientation"; print_quoted_string s;
     printf ")@]"
  | Block_rotation n ->
     printf "@[<1>(%s@ " "Block_rotation"; print_natural n; printf ")@]"
  | Block_show_name b ->
     printf "@[<1>(%s@ " "Block_show_name"; print_bool b; printf ")@]"
  | Block_font_and_color f ->
     printf "@[<1>(%s@ " "Block_font_and_color"; print_font_and_color f;
     printf ")@]"

and print_block_defaults =
  (function l_b -> print_list (print_block_default) l_b);;

let rec print_block_parameter_defaults = function
  {block_type = b; parameter_defaults = b0; } ->
    printf "@[<1>{"; printf "@[<1>block_type =@ "; print_block_type b;
    printf ";@]@ "; printf "@[<1>parameter_defaults =@ "; print_bindings b0;
    printf ";@]@ "; printf "@,}@]"

and print_block_parameter_defaults_list =
  (function l_b -> print_list (print_block_parameter_defaults) l_b);;

let rec print_line_default = function
  | Line_font_item f ->
     printf "@[<1>(%s@ " "Line_font_item"; print_font_item f; printf ")@]"

and print_line_defaults =
  (function l_l -> print_list (print_line_default) l_l);;

let rec print_annotation_default =
  (function p_f -> print_poly_annotation_default (print_font_and_color) p_f)

and print_annotation_defaults =
  (function l_a -> print_list (print_annotation_default) l_a);;

let rec print_line = function
  | Line l -> printf "@[<1>(%s@ " "Line"; print_line_items l; printf ")@]"

and print_line_items = (function l_l -> print_list (print_line_item) l_l)

and print_line_item = function
  | Line_name l ->
     printf "@[<1>(%s@ " "Line_name"; print_line_name l; printf ")@]"
  | Line_type l ->
     printf "@[<1>(%s@ " "Line_type"; print_line_type l; printf ")@]"
  | Line_labels l ->
     printf "@[<1>(%s@ " "Line_labels"; print_labels l; printf ")@]"
  | Line_points p ->
     printf "@[<1>(%s@ " "Line_points"; print_points p; printf ")@]"
  | Line_source s ->
     printf "@[<1>(%s@ " "Line_source"; print_source s; printf ")@]"
  | Line_target t ->
     printf "@[<1>(%s@ " "Line_target"; print_target t; printf ")@]"
  | Line_default l ->
     printf "@[<1>(%s@ " "Line_default"; print_line_default l; printf ")@]"

and print_source = function
  | Source c -> printf "@[<1>(%s@ " "Source"; print_connector c; printf ")@]"

and print_connector = function
  {connector_block = b; connector_port = p; } ->
    printf "@[<1>{"; printf "@[<1>connector_block =@ "; print_block_name b;
    printf ";@]@ "; printf "@[<1>connector_port =@ "; print_port_value p;
    printf ";@]@ "; printf "@,}@]"

and print_port_value = function
  | Port_trigger -> printf "Port_trigger"
  | Port_enable -> printf "Port_enable" | Port_state -> printf "Port_state"
  | Port_number n ->
     printf "@[<1>(%s@ " "Port_number"; print_natural n; printf ")@]"
  | Port_ident i ->
     printf "@[<1>(%s@ " "Port_ident"; print_ident i; printf ")@]"

and print_target = function
  | Target_destination d ->
     printf "@[<1>(%s@ " "Target_destination"; print_destination d;
     printf ")@]"
  | Target_branch b ->
     printf "@[<1>(%s@ " "Target_branch"; print_branch b; printf ")@]"

and print_destination = function
  | Destination c ->
     printf "@[<1>(%s@ " "Destination"; print_connector c; printf ")@]"

and print_branch = function
  | Branch b ->
     printf "@[<1>(%s@ " "Branch"; print_branch_items b; printf ")@]"

and print_branch_item = function
  | Branch_type c ->
     printf "@[<1>(%s@ " "Branch_type"; print_connect_type c; printf ")@]"
  | Branch_labels l ->
     printf "@[<1>(%s@ " "Branch_labels"; print_labels l; printf ")@]"
  | Branch_points p ->
     printf "@[<1>(%s@ " "Branch_points"; print_points p; printf ")@]"
  | Branch_source s ->
     printf "@[<1>(%s@ " "Branch_source"; print_source s; printf ")@]"
  | Branch_target t ->
     printf "@[<1>(%s@ " "Branch_target"; print_target t; printf ")@]"

and print_branch_items = (function l_b -> print_list (print_branch_item) l_b)

and print_points = (function i -> print_integer_matrix i)

and print_labels = (function i -> print_integer_matrix i)

and print_lines = (function l_l -> print_list (print_line) l_l);;

let rec print_annotation = function
  | Annotation a ->
     printf "@[<1>(%s@ " "Annotation"; print_annotation_items a; printf ")@]"

and print_annotation_items =
  (function l_a -> print_list (print_annotation_item) l_a)

and print_annotation_item = function
  | Annotation_name n ->
     printf "@[<1>(%s@ " "Annotation_name"; print_name n; printf ")@]"
  | Annotation_position p ->
     printf "@[<1>(%s@ " "Annotation_position"; print_position p;
     printf ")@]"
  | Annotation_default a ->
     printf "@[<1>(%s@ " "Annotation_default"; print_annotation_default a;
     printf ")@]"

and print_position = (function n -> print_naturals n)

and print_naturals = (function l_n -> print_list (print_natural) l_n)

and print_annotations = (function l_a -> print_list (print_annotation) l_a);;

let rec print_array_description = function
  {array_type = a; array_dimension = d; array_bindings = a0;
   array_propname = p; 
  } ->
    printf "@[<1>{"; printf "@[<1>array_type =@ "; print_array_type a;
    printf ";@]@ "; printf "@[<1>array_dimension =@ "; print_dimension d;
    printf ";@]@ "; printf "@[<1>array_bindings =@ "; print_array_items a0;
    printf ";@]@ "; printf "@[<1>array_propname =@ "; print_prop_name p;
    printf ";@]@ "; printf "@,}@]"

and print_dimension = (function s -> print_simple_value s)

and print_array_items = (function l_a -> print_list (print_array_item) l_a)

and print_array_item = function
  | Array_name a ->
     printf "@[<1>(%s@ " "Array_name"; print_array_name a; printf ")@]"
  | Array_binding b ->
     printf "@[<1>(%s@ " "Array_binding"; print_binding b; printf ")@]"
  | Array_vendor_bindings (v, c, v0) ->
     printf "@[<1>(%s@ " "Array_vendor_bindings"; printf "@[<1>(";
     print_vendor_name v; printf ",@ "; print_config_name c; printf ",@ ";
     print_vendor_items v0; printf ")@]"; printf ")@]"
  | Array_configset (v, v0) ->
     printf "@[<1>(%s@ " "Array_configset"; printf "@[<1>(";
     print_vendor_name v; printf ",@ "; print_vendor_items v0; printf ")@]";
     printf ")@]"
  | Array_sub_array a ->
     printf "@[<1>(%s@ " "Array_sub_array"; print_array_description a;
     printf ")@]"
  | Array_custom_property a ->
     printf "@[<1>(%s@ " "Array_custom_property";
     print_array_custom_property a; printf ")@]"

and print_vendor_name = function
  | Simulink -> printf "Simulink" | Scicos -> printf "Scicos"
  | Ui u -> printf "@[<1>(%s@ " "Ui"; print_ui_name u; printf ")@]"

and print_vendor_items = (function l_v -> print_list (print_vendor_item) l_v)

and print_vendor_item = function
  | Vendor_backupclass b ->
     printf "@[<1>(%s@ " "Vendor_backupclass"; print_backupclass_name b;
     printf ")@]"
  | Vendor_binding a ->
     printf "@[<1>(%s@ " "Vendor_binding"; print_array_item a; printf ")@]"
  | Vendor_object_id n ->
     printf "@[<1>(%s@ " "Vendor_object_id"; print_natural n; printf ")@]"
  | Vendor_propname p ->
     printf "@[<1>(%s@ " "Vendor_propname"; print_prop_name p; printf ")@]"

and print_array_custom_property = function
  {custom_property_type = b; custom_property_enum_str_pairs = e;
   custom_property_name = p; custom_property_value = s; 
  } ->
    printf "@[<1>{"; printf "@[<1>custom_property_type =@ ";
    print_block_interface_parameter_type b; printf ";@]@ ";
    printf "@[<1>custom_property_enum_str_pairs =@ ";
    print_enum_string_pairs e; printf ";@]@ ";
    printf "@[<1>custom_property_name =@ "; print_prop_name p;
    printf ";@]@ "; printf "@[<1>custom_property_value =@ ";
    print_simple_value s; printf ";@]@ "; printf "@,}@]"

and print_enum_string_pairs =
  (function l_e -> print_list (print_enum_string_pair) l_e)

and print_enum_string_pair =
  (function (s, n) ->
    printf "@[<1>("; print_simple_value s; printf ",@ "; print_name n;
    printf ")@]");;

let rec print_block = function
  | Block b -> printf "@[<1>(%s@ " "Block"; print_block_items b; printf ")@]"

and print_block_items = (function l_b -> print_list (print_block_item) l_b)

and print_block_item = function
  | Block_type b ->
     printf "@[<1>(%s@ " "Block_type"; print_block_type b; printf ")@]"
  | Block_name b ->
     printf "@[<1>(%s@ " "Block_name"; print_block_name b; printf ")@]"
  | Block_source_block b ->
     printf "@[<1>(%s@ " "Block_source_block"; print_block_source_block b;
     printf ")@]"
  | Block_source_type b ->
     printf "@[<1>(%s@ " "Block_source_type"; print_block_source_type b;
     printf ")@]"
  | Block_array a ->
     printf "@[<1>(%s@ " "Block_array"; print_array_description a;
     printf ")@]"
  | Block_system s ->
     printf "@[<1>(%s@ " "Block_system"; print_system_section s; printf ")@]"
  | Block_port b ->
     printf "@[<1>(%s@ " "Block_port"; print_block_port b; printf ")@]"
  | Block_ports_description b ->
     printf "@[<1>(%s@ " "Block_ports_description";
     print_block_ports_description b; printf ")@]"
  | Block_position p ->
     printf "@[<1>(%s@ " "Block_position"; print_position p; printf ")@]"
  | Block_sid b ->
     printf "@[<1>(%s@ " "Block_sid"; print_block_sid b; printf ")@]"
  | Block_tag s ->
     printf "@[<1>(%s@ " "Block_tag"; print_simple_value s; printf ")@]"
  | Block_default b ->
     printf "@[<1>(%s@ " "Block_default"; print_block_default b; printf ")@]"
  | Block_binding b ->
     printf "@[<1>(%s@ " "Block_binding"; print_binding b; printf ")@]"

and print_block_ports_description = (function n -> print_naturals n)

and print_block_port = function
  {port_number = n; port_name = p; port_bindings = b; } ->
    printf "@[<1>{"; printf "@[<1>port_number =@ "; print_natural n;
    printf ";@]@ "; printf "@[<1>port_name =@ "; print_port_name p;
    printf ";@]@ "; printf "@[<1>port_bindings =@ "; print_bindings b;
    printf ";@]@ "; printf "@,}@]"

and print_port_name = (function o_n -> print_option (print_name) o_n)

and print_system_section = function
  {system_name = s; system_location = l; system_bindings = b;
   system_blocks = b0; system_lines = l0; system_annotations = a; 
  } ->
    printf "@[<1>{"; printf "@[<1>system_name =@ "; print_system_name s;
    printf ";@]@ "; printf "@[<1>system_location =@ "; print_location l;
    printf ";@]@ "; printf "@[<1>system_bindings =@ "; print_bindings b;
    printf ";@]@ "; printf "@[<1>system_blocks =@ "; print_blocks b0;
    printf ";@]@ "; printf "@[<1>system_lines =@ "; print_lines l0;
    printf ";@]@ "; printf "@[<1>system_annotations =@ ";
    print_annotations a; printf ";@]@ "; printf "@,}@]"

and print_location = (function n -> print_naturals n)

and print_blocks = (function l_b -> print_list (print_block) l_b);;

let rec print_model_section = function
  {model_name = m; configuration_set_parameters = c;
   model_configurations = m0; model_configuration_id = m1;
   workspace_section = w; block_defaults_section = b;
   block_parameter_defaults_section = l_b; annotation_defaults_section = a;
   line_defaults_section = l; system_section = s; 
  } ->
    printf "@[<1>{"; printf "@[<1>model_name =@ "; print_model_name m;
    printf ";@]@ "; printf "@[<1>configuration_set_parameters =@ ";
    print_configuration_set_parameters c; printf ";@]@ ";
    printf "@[<1>model_configurations =@ "; print_model_configurations m0;
    printf ";@]@ "; printf "@[<1>model_configuration_id =@ ";
    print_model_configuration_id m1; printf ";@]@ ";
    printf "@[<1>workspace_section =@ "; print_workspace_section w;
    printf ";@]@ "; printf "@[<1>block_defaults_section =@ ";
    print_block_defaults b; printf ";@]@ ";
    printf "@[<1>block_parameter_defaults_section =@ ";
    print_list (print_block_parameter_defaults) l_b; printf ";@]@ ";
    printf "@[<1>annotation_defaults_section =@ ";
    print_annotation_defaults a; printf ";@]@ ";
    printf "@[<1>line_defaults_section =@ "; print_line_defaults l;
    printf ";@]@ "; printf "@[<1>system_section =@ "; print_system_section s;
    printf ";@]@ "; printf "@,}@]"

and print_configuration_set_parameters =
  (function l_c -> print_list (print_configuration_set_parameter) l_c)

and print_configuration_set_parameter = function
  | Configuration_graphical_interface g ->
     printf "@[<1>(%s@ " "Configuration_graphical_interface";
     print_graphical_interface_items g; printf ")@]"
  | Configuration_binding s ->
     printf "@[<1>(%s@ " "Configuration_binding"; print_simple_binding s;
     printf ")@]"
  | Configuration_vendor_bindings v ->
     printf "@[<1>(%s@ " "Configuration_vendor_bindings";
     print_vendor_binding v; printf ")@]"

and print_vendor_binding = function
  {vendor_name = v; config_name = c; vendor_items = v0; } ->
    printf "@[<1>{"; printf "@[<1>vendor_name =@ "; print_vendor_name v;
    printf ";@]@ "; printf "@[<1>config_name =@ "; print_config_name c;
    printf ";@]@ "; printf "@[<1>vendor_items =@ "; print_vendor_items v0;
    printf ";@]@ "; printf "@,}@]"

and print_graphical_interface_items =
  (function l_g -> print_list (print_graphical_interface_item) l_g)

and print_graphical_interface_item = function
  | Graphical_inport i ->
     printf "@[<1>(%s@ " "Graphical_inport"; print_io_port_binding_items i;
     printf ")@]"
  | Graphical_inport_number n ->
     printf "@[<1>(%s@ " "Graphical_inport_number"; print_natural n;
     printf ")@]"
  | Graphical_outport_number n ->
     printf "@[<1>(%s@ " "Graphical_outport_number"; print_natural n;
     printf ")@]"
  | Graphical_outport i ->
     printf "@[<1>(%s@ " "Graphical_outport"; print_io_port_binding_items i;
     printf ")@]"
  | Graphical_binding b ->
     printf "@[<1>(%s@ " "Graphical_binding"; print_binding b; printf ")@]"

and print_io_port_binding_items =
  (function l_i -> print_list (print_io_port_binding_item) l_i)

and print_io_port_binding_item = function
  | Io_port_name n ->
     printf "@[<1>(%s@ " "Io_port_name"; print_name n; printf ")@]"
  | Io_port_binding b ->
     printf "@[<1>(%s@ " "Io_port_binding"; print_binding b; printf ")@]"

and print_model_configurations = (function a -> print_array_description a)

and print_model_configuration_id =
  (function o_c -> print_option (print_configuration_id) o_c)

and print_configuration_id = function
  {configuration_vendor = v; configuration_name = c;
   configuration_propname = p; configuration_object_id = n; 
  } ->
    printf "@[<1>{"; printf "@[<1>configuration_vendor =@ ";
    print_vendor_name v; printf ";@]@ ";
    printf "@[<1>configuration_name =@ "; print_config_name c;
    printf ";@]@ "; printf "@[<1>configuration_propname =@ ";
    print_prop_name p; printf ";@]@ ";
    printf "@[<1>configuration_object_id =@ "; print_natural n;
    printf ";@]@ "; printf "@,}@]"

and print_workspace_section =
  (function o_w -> print_option (print_workspace_section_items) o_w)

and print_workspace_section_items =
  (function l_w -> print_list (print_workspace_section_item) l_w)

and print_workspace_section_item = function
  | Wsdatasource_item s ->
     printf "@[<1>(%s@ " "Wsdatasource_item"; print_quoted_string s;
     printf ")@]"
  | Wsmatfilename_item s ->
     printf "@[<1>(%s@ " "Wsmatfilename_item"; print_quoted_string s;
     printf ")@]"
  | Wsmcode_item s ->
     printf "@[<1>(%s@ " "Wsmcode_item"; print_simple_value s; printf ")@]"
  | Wsmdlfiledata_item s ->
     printf "@[<1>(%s@ " "Wsmdlfiledata_item"; print_quoted_string s;
     printf ")@]";;

let rec print_matdata_section = (function m -> print_matdata_section_item m)

and print_matdata_section_item = function
  {matdata_num_records = n; matdata_records = m; } ->
    printf "@[<1>{"; printf "@[<1>matdata_num_records =@ "; print_natural n;
    printf ";@]@ "; printf "@[<1>matdata_records =@ ";
    print_matdata_records m; printf ";@]@ "; printf "@,}@]"

and print_matdata_records =
  (function l_m -> print_list (print_matdata_record) l_m)

and print_matdata_record = function
  {matdata_record_tag = t; matdata_record_data = s; } ->
    printf "@[<1>{"; printf "@[<1>matdata_record_tag =@ "; print_tag t;
    printf ";@]@ "; printf "@[<1>matdata_record_data =@ ";
    print_quoted_string s; printf ";@]@ "; printf "@,}@]";;

let rec print_stateflow_section =
  (function s -> print_stateflow_section_items s)

and print_stateflow_section_items =
  (function l_s -> print_list (print_stateflow_section_item) l_s)

and print_stateflow_section_item = function
  | Stateflow_machine s ->
     printf "@[<1>(%s@ " "Stateflow_machine"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_target s ->
     printf "@[<1>(%s@ " "Stateflow_target"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_chart s ->
     printf "@[<1>(%s@ " "Stateflow_chart"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_event s ->
     printf "@[<1>(%s@ " "Stateflow_event"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_state s ->
     printf "@[<1>(%s@ " "Stateflow_state"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_junction s ->
     printf "@[<1>(%s@ " "Stateflow_junction"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_transition s ->
     printf "@[<1>(%s@ " "Stateflow_transition"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_data s ->
     printf "@[<1>(%s@ " "Stateflow_data"; print_stateflow_items s;
     printf ")@]"
  | Stateflow_instance s ->
     printf "@[<1>(%s@ " "Stateflow_instance"; print_stateflow_items s;
     printf ")@]"

and print_stateflow_items =
  (function l_s -> print_list (print_stateflow_item) l_s)

and print_stateflow_item = function
  | Stateflow_binding b ->
     printf "@[<1>(%s@ " "Stateflow_binding"; print_binding b; printf ")@]"
  | Stateflow_trigger i ->
     printf "@[<1>(%s@ " "Stateflow_trigger"; print_ident i; printf ")@]"
  | Stateflow_chart_ref n ->
     printf "@[<1>(%s@ " "Stateflow_chart_ref"; print_natural n; printf ")@]"
  | Stateflow_machine_ref s ->
     printf "@[<1>(%s@ " "Stateflow_machine_ref"; print_simple_value s;
     printf ")@]";;

let rec print_block_interface_parameters =
  (function l_b -> print_list (print_block_interface_parameter) l_b)

and print_block_interface_parameter =
  (function i_b ->
    print_ident_binding (print_block_interface_parameter_type) i_b);;

let rec print_block_interface = function
  {block_interface_type = b; block_interface_source_type = b0;
   block_interface_source_block = b1; block_interface_ports_description = b2;
   block_interface_parameters = b3; 
  } ->
    printf "@[<1>{"; printf "@[<1>block_interface_type =@ ";
    print_block_type b; printf ";@]@ ";
    printf "@[<1>block_interface_source_type =@ ";
    print_block_source_type b0; printf ";@]@ ";
    printf "@[<1>block_interface_source_block =@ ";
    print_block_source_block b1; printf ";@]@ ";
    printf "@[<1>block_interface_ports_description =@ ";
    print_block_ports_description b2; printf ";@]@ ";
    printf "@[<1>block_interface_parameters =@ ";
    print_block_interface_parameters b3; printf ";@]@ "; printf "@,}@]"

and print_interface_section_item = function
  | Block_interfaces l_b ->
     printf "@[<1>(%s@ " "Block_interfaces";
     print_list (print_block_interface) l_b; printf ")@]"

and print_interface_section = (function i -> print_interface_section_item i);;

let rec print_implementation_section_item = function
  | Implementation_library m ->
     printf "@[<1>(%s@ " "Implementation_library"; print_model_section m;
     printf ")@]"
  | Implementation_matdata m ->
     printf "@[<1>(%s@ " "Implementation_matdata"; print_matdata_section m;
     printf ")@]"
  | Implementation_model m ->
     printf "@[<1>(%s@ " "Implementation_model"; print_model_section m;
     printf ")@]"
  | Implementation_stateflow s ->
     printf "@[<1>(%s@ " "Implementation_stateflow";
     print_stateflow_section s; printf ")@]"

and print_implementation_section =
  (function l_i -> print_list (print_implementation_section_item) l_i);;

let rec print_mdl_file = function
  | Implementation i ->
     printf "@[<1>(%s@ " "Implementation"; print_implementation_section i;
     printf ")@]"
  | Interface i ->
     printf "@[<1>(%s@ " "Interface"; print_interface_section i; printf ")@]";;

(* End of Camlpp generated code *)
