(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Ident_print;;

open Mdl_basics_print;;

open Mdl_block_types_print;;

open Mdl_ast_print;;

let print_component_name ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let rec print_deep_binding ppf = function
  | d_b_i -> Binding_print.print_ident_binding print_deep_value ppf d_b_i

and print_deep_value ppf = function
  | Mdl_deep_ast.Deep_bool b ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_bool"; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_float s ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_float";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_int s ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_int";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_string s ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_string";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_ident i ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_ident"; print_ident ppf i;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_bindings d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_bindings";
    print_deep_bindings ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_vector d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_vector"; print_deep_values ppf d;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_matrix d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_matrix"; print_deep_values ppf d;
    Format.fprintf ppf "%,@]"

and print_deep_bindings ppf = function
  | d_l -> Lib_print.print_List print_deep_binding ppf d_l

and print_deep_values ppf = function
  | d_l -> Lib_print.print_List print_deep_value ppf d_l
;;

let rec print_deep_color ppf = function
  | Mdl_deep_ast.Deep_red -> Format.fprintf ppf "%s" "Deep_red"
  | Mdl_deep_ast.Deep_green -> Format.fprintf ppf "%s" "Deep_green"
  | Mdl_deep_ast.Deep_blue -> Format.fprintf ppf "%s" "Deep_blue"
  | Mdl_deep_ast.Deep_cyan -> Format.fprintf ppf "%s" "Deep_cyan"
  | Mdl_deep_ast.Deep_magenta -> Format.fprintf ppf "%s" "Deep_magenta"
  | Mdl_deep_ast.Deep_yellow -> Format.fprintf ppf "%s" "Deep_yellow"
  | Mdl_deep_ast.Deep_white -> Format.fprintf ppf "%s" "Deep_white"
  | Mdl_deep_ast.Deep_black -> Format.fprintf ppf "%s" "Deep_black"
  | Mdl_deep_ast.Deep_grey -> Format.fprintf ppf "%s" "Deep_grey"
  | Mdl_deep_ast.Deep_orange -> Format.fprintf ppf "%s" "Deep_orange"
  | Mdl_deep_ast.Deep_lightred -> Format.fprintf ppf "%s" "Deep_lightred"
  | Mdl_deep_ast.Deep_lightgreen -> Format.fprintf ppf "%s" "Deep_lightgreen"
  | Mdl_deep_ast.Deep_lightblue -> Format.fprintf ppf "%s" "Deep_lightblue"
  | Mdl_deep_ast.Deep_lightgrey -> Format.fprintf ppf "%s" "Deep_lightgrey"
  | Mdl_deep_ast.Deep_darkred -> Format.fprintf ppf "%s" "Deep_darkred"
  | Mdl_deep_ast.Deep_darkgreen -> Format.fprintf ppf "%s" "Deep_darkgreen"
  | Mdl_deep_ast.Deep_darkblue -> Format.fprintf ppf "%s" "Deep_darkblue"
  | Mdl_deep_ast.Deep_darkgrey -> Format.fprintf ppf "%s" "Deep_darkgrey"
  | Mdl_deep_ast.Deep_rgb r ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_rgb"; print_rgb_color ppf r;
    Format.fprintf ppf "%,@]"

and print_rgb_color ppf = function
  | { Mdl_deep_ast.red = f; Mdl_deep_ast.green = f0; Mdl_deep_ast.blue = f1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,"; Format.fprintf ppf "%,@[<1>red =@ ";
    Lib_print.print_quoted_float ppf f; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>green =@ ";
    Lib_print.print_quoted_float ppf f0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>blue =@ ";
    Lib_print.print_quoted_float ppf f1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let rec print_deep_position ppf = function
  | {
      Mdl_deep_ast.xmin = n;
      Mdl_deep_ast.ymin = n0;
      Mdl_deep_ast.xmax = n1;
      Mdl_deep_ast.ymax = n2;
    } ->
    Format.fprintf ppf "%,@[<1>{@,"; Format.fprintf ppf "%,@[<1>xmin =@ ";
    print_natural ppf n; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ymin =@ "; print_natural ppf n0;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>xmax =@ ";
    print_natural ppf n1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ymax =@ "; print_natural ppf n2;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_deep_font ppf = function
  | {
      Mdl_deep_ast.deep_font_name = f_o;
      Mdl_deep_ast.deep_font_angle = f_o0;
      Mdl_deep_ast.deep_font_size = n_o;
      Mdl_deep_ast.deep_font_weight = f_o1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_font_name =@ ";
    Lib_print.print_Option print_font_name ppf f_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_font_angle =@ ";
    Lib_print.print_Option print_font_angle ppf f_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_font_size =@ ";
    Lib_print.print_Option print_natural ppf n_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_font_weight =@ ";
    Lib_print.print_Option print_font_weight ppf f_o1;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_font_angle ppf = function
  | Mdl_deep_ast.Angle_italic -> Format.fprintf ppf "%s" "Angle_italic"
  | Mdl_deep_ast.Angle_normal -> Format.fprintf ppf "%s" "Angle_normal"
  | Mdl_deep_ast.Angle_oblique -> Format.fprintf ppf "%s" "Angle_oblique"

and print_font_weight ppf = function
  | Mdl_deep_ast.Weight_normal -> Format.fprintf ppf "%s" "Weight_normal"
  | Mdl_deep_ast.Weight_bold -> Format.fprintf ppf "%s" "Weight_bold"

and print_deep_port ppf = function
  | {
      Mdl_deep_ast.deep_port_number = n;
      Mdl_deep_ast.deep_port_name = p;
      Mdl_deep_ast.deep_port_bindings = d;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_port_number =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_port_name =@ "; print_port_name ppf p;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_port_bindings =@ ";
    print_deep_bindings ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_ports ppf = function
  | d_l -> Lib_print.print_List print_deep_port ppf d_l

and print_deep_state ppf = function | d -> print_deep_value ppf d

and print_deep_tag ppf = function | d -> print_deep_value ppf d

and print_deep_rotation ppf = function | n -> print_natural ppf n

and print_deep_mirror ppf = function | b -> Lib_print.print_bool ppf b

and print_deep_zorder ppf = function | i -> Lib_print.print_quoted_int ppf i

and print_deep_annotation_position ppf = function
  | { Mdl_deep_ast.xpos = n; Mdl_deep_ast.ypos = n0; } ->
    Format.fprintf ppf "%,@[<1>{@,"; Format.fprintf ppf "%,@[<1>xpos =@ ";
    print_natural ppf n; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>ypos =@ "; print_natural ppf n0;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let print_deep_orientation ppf = function
  | Mdl_deep_ast.Orientation_right ->
    Format.fprintf ppf "%s" "Orientation_right"
  | Mdl_deep_ast.Orientation_left ->
    Format.fprintf ppf "%s" "Orientation_left"
  | Mdl_deep_ast.Orientation_up -> Format.fprintf ppf "%s" "Orientation_up"
  | Mdl_deep_ast.Orientation_down ->
    Format.fprintf ppf "%s" "Orientation_down"
;;

let print_deep_placement ppf = function
  | Mdl_deep_ast.Deep_placement_normal ->
    Format.fprintf ppf "%s" "Deep_placement_normal"
  | Mdl_deep_ast.Deep_placement_alternate ->
    Format.fprintf ppf "%s" "Deep_placement_alternate"
;;

let print_deep_font_and_color ppf = function
  | Mdl_deep_ast.Deep_background d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_background"; print_deep_color ppf d;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_drop_shadow b ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_drop_shadow";
    Lib_print.print_bool ppf b; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_font d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_font"; print_deep_font ppf d;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_foreground d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_foreground"; print_deep_color ppf d;
    Format.fprintf ppf "%,@]"
;;

let print_deep_ports_description ppf = function
  | {
      Mdl_deep_ast.port_nin = n;
      Mdl_deep_ast.port_nout = n0;
      Mdl_deep_ast.port_enable = b;
      Mdl_deep_ast.port_trigger = b0;
      Mdl_deep_ast.port_state = b1;
      Mdl_deep_ast.port_niin = n1;
      Mdl_deep_ast.port_niout = n2;
      Mdl_deep_ast.port_ifaction = b2;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>port_nin =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>port_nout =@ ";
    print_natural ppf n0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>port_enable =@ "; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>port_trigger =@ ";
    Lib_print.print_bool ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>port_state =@ "; Lib_print.print_bool ppf b1;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>port_niin =@ ";
    print_natural ppf n1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>port_niout =@ "; print_natural ppf n2;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>port_ifaction =@ ";
    Lib_print.print_bool ppf b2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let rec print_deep_block_graphical_default ppf = function
  | Mdl_deep_ast.Deep_block_mirror d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_mirror";
    print_deep_mirror ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_name_placement d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_name_placement";
    print_deep_placement ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_orientation d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_orientation";
    print_deep_orientation ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_rotation d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_rotation";
    print_deep_rotation ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_show_name b ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_show_name";
    Lib_print.print_bool ppf b; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_zorder d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_zorder";
    print_deep_zorder ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_ports d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_ports";
    print_deep_ports ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_ports_description d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_ports_description";
    print_deep_ports_description ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_font_and_color d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_font_and_color";
    print_deep_font_and_color ppf d; Format.fprintf ppf "%,@]"

and print_deep_block_graphical_defaults ppf = function
  | d_l -> Lib_print.print_List print_deep_block_graphical_default ppf d_l
;;

let rec print_deep_block_parameter_defaults ppf = function
  | {
      Mdl_deep_ast.deep_block_type = b;
      Mdl_deep_ast.deep_parameter_defaults = d;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_block_type =@ "; print_block_type ppf b;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_parameter_defaults =@ ";
    print_deep_bindings ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_annotation_graphical_defaults ppf = function
  | d_l ->
    Lib_print.print_List print_deep_annotation_graphical_default ppf d_l

and print_deep_annotation_graphical_default ppf = function
  | d_p ->
    print_poly_annotation_graphical_default print_deep_font_and_color ppf d_p

and print_deep_line_graphical_default ppf = function
  | d -> print_deep_font ppf d

and print_deep_mask_graphical_defaults ppf = function
  | d -> print_deep_bindings ppf d

and print_deep_mask_parameter_defaults ppf = function
  | d -> print_deep_bindings ppf d
;;

let print_deep_model_defaults ppf = function
  | {
      Mdl_deep_ast.deep_model_block_graphical_defaults = d;
      Mdl_deep_ast.deep_model_block_parameter_defaults = d_l;
      Mdl_deep_ast.deep_model_annotation_graphical_defaults = d0;
      Mdl_deep_ast.deep_model_line_graphical_defaults = d1;
      Mdl_deep_ast.deep_model_mask_graphical_defaults = d2;
      Mdl_deep_ast.deep_model_mask_parameter_defaults = d3;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_model_block_graphical_defaults =@ ";
    print_deep_block_graphical_defaults ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_block_parameter_defaults =@ ";
    Lib_print.print_List print_deep_block_parameter_defaults ppf d_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_annotation_graphical_defaults =@ ";
    print_deep_annotation_graphical_defaults ppf d0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_line_graphical_defaults =@ ";
    print_deep_line_graphical_default ppf d1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_mask_graphical_defaults =@ ";
    print_deep_mask_graphical_defaults ppf d2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_mask_parameter_defaults =@ ";
    print_deep_mask_parameter_defaults ppf d3; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

let rec print_deep_block pp_a ppf = function
  | Mdl_deep_ast.Deep_block_reference a_d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_reference";
    print_deep_block_reference pp_a ppf a_d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_regular a_d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_regular";
    print_deep_block_regular pp_a ppf a_d; Format.fprintf ppf "%,@]"

and print_deep_block_reference pp_a ppf = function
  | {
      Mdl_deep_ast.deep_block_ref_name = b;
      Mdl_deep_ast.deep_block_ref_sid = d_o;
      Mdl_deep_ast.deep_block_ref_source_type = b0;
      Mdl_deep_ast.deep_block_ref_source_block = b1;
      Mdl_deep_ast.deep_block_ref_body = a_l;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_block_ref_name =@ ";
    print_block_name ppf b; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_ref_sid =@ ";
    Lib_print.print_Option print_deep_sid ppf d_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_ref_source_type =@ ";
    print_block_source_type ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_ref_source_block =@ ";
    print_block_source_block ppf b1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_ref_body =@ ";
    Lib_print.print_List pp_a ppf a_l; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_block_regular pp_a ppf = function
  | {
      Mdl_deep_ast.deep_block_reg_name = b;
      Mdl_deep_ast.deep_block_reg_sid = d_o;
      Mdl_deep_ast.deep_block_reg_type = b0;
      Mdl_deep_ast.deep_block_reg_body = a_l;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_block_reg_name =@ ";
    print_block_name ppf b; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_reg_sid =@ ";
    Lib_print.print_Option print_deep_sid ppf d_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_reg_type =@ ";
    print_block_type ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_reg_body =@ ";
    Lib_print.print_List pp_a ppf a_l; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_sid ppf = function
  | m_b -> Mdl_ast_print.print_block_sid ppf m_b
;;

let rec print_deep_block_item ppf = function
  | Mdl_deep_ast.Deep_block_position d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_position";
    print_deep_position ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_sid d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_sid"; print_deep_sid ppf d;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_state d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_state";
    print_deep_state ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_tag d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_tag"; print_deep_tag ppf d;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_graphical_default d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_graphical_default";
    print_deep_block_graphical_default ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_binding d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_binding";
    print_deep_binding ppf d; Format.fprintf ppf "%,@]"

and print_deep_block_items ppf = function
  | d_l -> Lib_print.print_List print_deep_block_item ppf d_l
;;

let rec print_deep_line ppf = function
  | Mdl_deep_ast.Deep_line_connection d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_line_connection";
    print_deep_line_body ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_line_directed d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_line_directed";
    print_deep_line_body ppf d; Format.fprintf ppf "%,@]"

and print_deep_line_body ppf = function
  | {
      Mdl_deep_ast.deep_line_font = d_o;
      Mdl_deep_ast.deep_line_source = c_o;
      Mdl_deep_ast.deep_line_destination = c_o0;
      Mdl_deep_ast.deep_line_branches = d_l;
      Mdl_deep_ast.deep_line_name = l_o;
      Mdl_deep_ast.deep_line_labels = l_o0;
      Mdl_deep_ast.deep_line_points = d_o0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_line_font =@ ";
    Lib_print.print_Option print_deep_font ppf d_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_line_source =@ ";
    Lib_print.print_Option print_connector ppf c_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_line_destination =@ ";
    Lib_print.print_Option print_connector ppf c_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_line_branches =@ ";
    Lib_print.print_List print_deep_branch ppf d_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_line_name =@ ";
    Lib_print.print_Option print_line_name ppf l_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_line_labels =@ ";
    Lib_print.print_Option print_labels ppf l_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_line_points =@ ";
    Lib_print.print_Option print_deep_points ppf d_o0;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_deep_point ppf = function
  | { Mdl_deep_ast.deep_x = n; Mdl_deep_ast.deep_y = n0; } ->
    Format.fprintf ppf "%,@[<1>{@,"; Format.fprintf ppf "%,@[<1>deep_x =@ ";
    print_natural ppf n; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_y =@ "; print_natural ppf n0;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_deep_points ppf = function
  | d_l -> Lib_print.print_List print_deep_point ppf d_l

and print_deep_branch ppf = function
  | Mdl_deep_ast.Deep_branch_connection (c, d) ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_branch_connection";
    Format.fprintf ppf "%,@[<1>(@,"; print_connect_type ppf c;
    Format.fprintf ppf "%,,@ "; print_deep_branch_body ppf d;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_branch_directed d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_branch_directed";
    print_deep_branch_body ppf d; Format.fprintf ppf "%,@]"

and print_deep_branch_body ppf = function
  | {
      Mdl_deep_ast.deep_branch_source = c_o;
      Mdl_deep_ast.deep_branch_destination = c_o0;
      Mdl_deep_ast.deep_branch_branches = d_l;
      Mdl_deep_ast.deep_branch_labels = l_o;
      Mdl_deep_ast.deep_branch_points = d_o;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_branch_source =@ ";
    Lib_print.print_Option print_connector ppf c_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_branch_destination =@ ";
    Lib_print.print_Option print_connector ppf c_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_branch_branches =@ ";
    Lib_print.print_List print_deep_branch ppf d_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_branch_labels =@ ";
    Lib_print.print_Option print_labels ppf l_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_branch_points =@ ";
    Lib_print.print_Option print_deep_points ppf d_o;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_deep_annotation ppf = function
  | {
      Mdl_deep_ast.deep_annotation_name = a;
      Mdl_deep_ast.deep_annotation_position = d;
      Mdl_deep_ast.deep_annotation_font = d0;
      Mdl_deep_ast.deep_annotation_graphical = d1;
      Mdl_deep_ast.deep_annotation_graphical_defaults = d2;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_annotation_name =@ ";
    print_annotation_name ppf a; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_annotation_position =@ ";
    print_deep_annotation_position ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_annotation_font =@ ";
    print_deep_font ppf d0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_annotation_graphical =@ ";
    print_deep_font_and_colors ppf d1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_annotation_graphical_defaults =@ ";
    print_deep_annotation_graphical_defaults ppf d2;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_deep_font_and_colors ppf = function
  | d_l -> Lib_print.print_List print_deep_font_and_color ppf d_l
;;

let rec print_deep_block_body_element ppf = function
  | Mdl_deep_ast.Deep_block_bindings d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_bindings";
    print_deep_block_items ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_array d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_array";
    print_deep_array_description ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_object d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_object";
    print_deep_object_description ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_system d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_system";
    print_deep_system ppf d; Format.fprintf ppf "%,@]"

and print_deep_system ppf = function
  | {
      Mdl_deep_ast.deep_system_name = s;
      Mdl_deep_ast.deep_system_location = d;
      Mdl_deep_ast.deep_system_bindings = d0;
      Mdl_deep_ast.deep_system_blocks = d1;
      Mdl_deep_ast.deep_system_lines = d2;
      Mdl_deep_ast.deep_system_annotations = d3;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_system_name =@ ";
    print_system_name ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_system_location =@ ";
    print_deep_location ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_system_bindings =@ ";
    print_deep_bindings ppf d0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_system_blocks =@ ";
    print_deep_system_blocks ppf d1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_system_lines =@ ";
    print_deep_lines ppf d2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_system_annotations =@ ";
    print_deep_annotations ppf d3; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_location ppf = function | d -> print_deep_position ppf d

and print_deep_array_description ppf = function
  | {
      Mdl_deep_ast.deep_array_type = a;
      Mdl_deep_ast.deep_array_bindings = d;
      Mdl_deep_ast.deep_array_propname = p;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_array_type =@ "; print_array_type ppf a;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_array_bindings =@ ";
    print_deep_array_items ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_array_propname =@ ";
    print_prop_name ppf p; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_array_items ppf = function
  | d_a -> Lib_print.print_Array print_deep_array_item ppf d_a

and print_deep_array_item ppf = function
  | Mdl_deep_ast.Deep_array_name a ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_name"; print_array_name ppf a;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_array_sub_array d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_sub_array";
    print_deep_array_description ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_array_custom_property a ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_custom_property";
    print_array_custom_property ppf a; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_array_matstruct m ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_matstruct";
    print_matstruct_items ppf m; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_array_object d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_object";
    print_deep_object_description ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_array_vendor_binding v ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_vendor_binding";
    print_vendor_binding ppf v; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_array_vendor_configset (v, v0) ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_vendor_configset";
    Format.fprintf ppf "%,@[<1>(@,"; print_vendor_name ppf v;
    Format.fprintf ppf "%,,@ "; print_vendor_items ppf v0;
    Format.fprintf ppf "%,@,)@]"; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_array_binding d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_array_binding";
    print_deep_binding ppf d; Format.fprintf ppf "%,@]"

and print_deep_object_description ppf = function
  | {
      Mdl_deep_ast.deep_object_id = o;
      Mdl_deep_ast.deep_object_classname = c_o;
      Mdl_deep_ast.deep_object_propname = p_o;
      Mdl_deep_ast.deep_object_items = d;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_object_id =@ "; print_object_id ppf o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_object_classname =@ ";
    Lib_print.print_Option print_class_name ppf c_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_object_propname =@ ";
    Lib_print.print_Option print_prop_name ppf p_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_object_items =@ ";
    print_deep_object_items ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_object_items ppf = function
  | d_l -> Lib_print.print_List print_deep_object_item ppf d_l

and print_deep_object_item ppf = function
  | Mdl_deep_ast.Deep_object_type o ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_object_type";
    print_object_type ppf o; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_object_name o ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_object_name";
    print_object_name ppf o; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_object_vendor_binding v ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_object_vendor_binding";
    print_vendor_item ppf v; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_object_array d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_object_array";
    print_deep_array_description ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_object_item d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_object_item";
    print_deep_object_description ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_object_binding d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_object_binding";
    print_deep_binding ppf d; Format.fprintf ppf "%,@]"

and print_deep_lines ppf = function
  | d_l -> Lib_print.print_List print_deep_line ppf d_l

and print_deep_annotations ppf = function
  | d_l -> Lib_print.print_List print_deep_annotation ppf d_l

and print_deep_system_blocks ppf = function
  | d_l -> Lib_print.print_List print_deep_system_block ppf d_l

and print_deep_system_block ppf = function
  | d_d -> print_deep_block print_deep_block_body_element ppf d_d
;;

let rec print_deep_model_configuration_section ppf = function
  | {
      Mdl_deep_ast.deep_graphical_parameters = g_l;
      Mdl_deep_ast.deep_configuration_bindings = i_d_h_t;
      Mdl_deep_ast.deep_vendor_bindings = v;
      Mdl_deep_ast.deep_object_bindings = o;
      Mdl_deep_ast.deep_model_configurations = d;
      Mdl_deep_ast.deep_model_configuration_set_section = m;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_graphical_parameters =@ ";
    Lib_print.print_List print_graphical_interface_item ppf g_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_configuration_bindings =@ ";
    Hash_table_print.print_t print_ident print_deep_value ppf i_d_h_t;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_vendor_bindings =@ ";
    print_vendor_bindings ppf v; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_object_bindings =@ ";
    print_object_descriptions ppf o; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_configurations =@ ";
    print_deep_model_configurations ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_configuration_set_section =@ ";
    print_model_configuration_set_section ppf m;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"

and print_vendor_bindings ppf = function
  | v_l -> Lib_print.print_List print_vendor_binding ppf v_l

and print_object_descriptions ppf = function
  | m_o_l ->
    Lib_print.print_List Mdl_ast_print.print_object_description ppf m_o_l

and print_deep_model_configurations ppf = function
  | d_l -> Lib_print.print_List print_deep_model_configuration ppf d_l

and print_deep_model_configuration ppf = function
  | {
      Mdl_deep_ast.deep_configuration_name = c;
      Mdl_deep_ast.deep_configuration_object_id = n;
      Mdl_deep_ast.deep_configuration_vendor_bindings = v;
      Mdl_deep_ast.deep_configuration_vendor_components = v0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_configuration_name =@ ";
    print_config_name ppf c; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_configuration_object_id =@ ";
    print_natural ppf n; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_configuration_vendor_bindings =@ ";
    print_vendor_items ppf v; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_configuration_vendor_components =@ ";
    print_vendor_components ppf v0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_vendor_components ppf = function
  | v_l -> Lib_print.print_List print_vendor_component ppf v_l

and print_vendor_component ppf = function
  | (c, d) ->
    Format.fprintf ppf "%,@[<1>(@,"; print_component_name ppf c;
    Format.fprintf ppf "%,,@ "; print_deep_bindings ppf d;
    Format.fprintf ppf "%,@,)@]"
;;

let rec print_deep_model_body ppf = function
  | {
      Mdl_deep_ast.deep_model_name = m;
      Mdl_deep_ast.deep_model_explicit_file_name = p_e;
      Mdl_deep_ast.deep_model_configuration_section = d;
      Mdl_deep_ast.deep_model_workspace = d0;
      Mdl_deep_ast.deep_model_defaults = d1;
      Mdl_deep_ast.deep_model_system = d2;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_model_name =@ "; print_model_name ppf m;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_explicit_file_name =@ ";
    Path_print.print_explicit_file_name ppf p_e;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_configuration_section =@ ";
    print_deep_model_configuration_section ppf d;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_workspace =@ ";
    print_deep_model_workspace ppf d0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_defaults =@ ";
    print_deep_model_defaults ppf d1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_system =@ ";
    print_deep_system ppf d2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_model_workspace ppf = function
  | d_l -> Lib_print.print_List print_deep_model_workspace_item ppf d_l

and print_deep_model_workspace_item ppf = function
  | Mdl_deep_ast.Deep_code_workspace d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_code_workspace";
    print_deep_model_code_workspace_item ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_file_data_workspace d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_file_data_workspace";
    print_deep_model_file_data_workspace_item ppf d;
    Format.fprintf ppf "%,@]"

and print_deep_model_code_workspace_item ppf = function
  | {
      Mdl_deep_ast.workspace_data_source = s_o;
      Mdl_deep_ast.workspace_code_source = d;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>workspace_data_source =@ ";
    Lib_print.print_Option Lib_print.print_quoted_string ppf s_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>workspace_code_source =@ ";
    print_deep_code_source ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_code_source ppf = function
  | Mdl_deep_ast.Code_source_string s ->
    Format.fprintf ppf "@[<1>%s@ " "Code_source_string";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Code_source_file p_f ->
    Format.fprintf ppf "@[<1>%s@ " "Code_source_file";
    Path_print.print_file_name ppf p_f; Format.fprintf ppf "%,@]"

and print_deep_model_file_data_workspace_item ppf = function
  | {
      Mdl_deep_ast.workspace_file_data = p_f;
      Mdl_deep_ast.workspace_mat_file_name = p_f_o;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>workspace_file_data =@ ";
    Path_print.print_file_name ppf p_f; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>workspace_mat_file_name =@ ";
    Lib_print.print_Option Path_print.print_file_name ppf p_f_o;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let print_deep_model_implementation ppf = function
  | {
      Mdl_deep_ast.deep_model_body = d;
      Mdl_deep_ast.deep_model_matdata = m_m;
      Mdl_deep_ast.deep_model_stateflow = m_s;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_model_body =@ ";
    print_deep_model_body ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_matdata =@ ";
    Mdl_ast_print.print_matdata_records ppf m_m;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_model_stateflow =@ ";
    Mdl_ast_print.print_stateflow_section_items ppf m_s;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@,}@]"
;;

let rec print_deep_block_interface_binding ppf = function
  | d_b_i ->
    Binding_print.print_ident_binding
     print_deep_block_interface_parameter_type ppf d_b_i

and print_deep_block_interface_parameter_type ppf = function
  | Mdl_deep_ast.Parameter_type_bool ->
    Format.fprintf ppf "%s" "Parameter_type_bool"
  | Mdl_deep_ast.Parameter_type_string ->
    Format.fprintf ppf "%s" "Parameter_type_string"
  | Mdl_deep_ast.Parameter_type_enum ->
    Format.fprintf ppf "%s" "Parameter_type_enum"
  | Mdl_deep_ast.Parameter_type_matrix ->
    Format.fprintf ppf "%s" "Parameter_type_matrix"
  | Mdl_deep_ast.Parameter_type_list ->
    Format.fprintf ppf "%s" "Parameter_type_list"
  | Mdl_deep_ast.Parameter_type_rectangle ->
    Format.fprintf ppf "%s" "Parameter_type_rectangle"
;;

let rec print_deep_block_interface_body pp_ty ppf = function
  | {
      Mdl_deep_ast.deep_block_interface_type = t;
      Mdl_deep_ast.deep_block_interface_source_block = b_o;
      Mdl_deep_ast.deep_block_interface_ports_description = d;
      Mdl_deep_ast.deep_block_interface_parameters = d0;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_block_interface_type =@ "; pp_ty ppf t;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_interface_source_block =@ ";
    Lib_print.print_Option print_block_source_block ppf b_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_interface_ports_description =@ ";
    print_deep_ports_description ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_interface_parameters =@ ";
    print_deep_block_interface_bindings ppf d0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_block_interface_bindings ppf = function
  | d_l -> Lib_print.print_List print_deep_block_interface_binding ppf d_l
;;

let print_deep_block_interface ppf = function
  | Mdl_deep_ast.Deep_block_interface_simulink b_d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_interface_simulink";
    print_deep_block_interface_body print_block_type ppf b_d;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_interface_subsystem b_d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_interface_subsystem";
    print_deep_block_interface_body print_block_source_type ppf b_d;
    Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_block_interface_s_function b_d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_block_interface_s_function";
    print_deep_block_interface_body print_block_source_type ppf b_d;
    Format.fprintf ppf "%,@]"
;;

let rec print_deep_interface ppf = function
  | {
      Mdl_deep_ast.deep_interface_name = i;
      Mdl_deep_ast.deep_interface_explicit_file_name = p_e;
      Mdl_deep_ast.deep_block_interfaces = d;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>deep_interface_name =@ ";
    print_interface_name ppf i; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_interface_explicit_file_name =@ ";
    Path_print.print_explicit_file_name ppf p_e;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>deep_block_interfaces =@ ";
    print_deep_block_interfaces ppf d; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"

and print_deep_block_interfaces ppf = function
  | d_l -> Lib_print.print_List print_deep_block_interface ppf d_l
;;

let print_deep_implementation ppf = function
  | Mdl_deep_ast.Deep_implementation_model d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_implementation_model";
    print_deep_model_implementation ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_implementation_library d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_implementation_library";
    print_deep_model_implementation ppf d; Format.fprintf ppf "%,@]"
;;

let print_deep_simulink_file ppf = function
  | Mdl_deep_ast.Deep_implementation d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_implementation";
    print_deep_implementation ppf d; Format.fprintf ppf "%,@]"
  | Mdl_deep_ast.Deep_interface d ->
    Format.fprintf ppf "@[<1>%s@ " "Deep_interface";
    print_deep_interface ppf d; Format.fprintf ppf "%,@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
