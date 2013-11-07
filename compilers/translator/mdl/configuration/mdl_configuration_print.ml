(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Mdl_basics_print;;

let print_translator ppf = function
  | Mdl_configuration.T_simulink -> Format.fprintf ppf "%s" "T_simulink"
  | Mdl_configuration.T_mtlb -> Format.fprintf ppf "%s" "T_mtlb"
  | Mdl_configuration.T_sime -> Format.fprintf ppf "%s" "T_sime"
;;

let print_simulink_source_language ppf = function
  | Mdl_configuration.Mdl -> Format.fprintf ppf "%s" "Mdl"
  | Mdl_configuration.Slx -> Format.fprintf ppf "%s" "Slx"
  | Mdl_configuration.Xml -> Format.fprintf ppf "%s" "Xml"
;;

let print_simulink_target_language ppf = function
  | Mdl_configuration.ScicosLab -> Format.fprintf ppf "%s" "ScicosLab"
  | Mdl_configuration.Nsp -> Format.fprintf ppf "%s" "Nsp"
  | Mdl_configuration.Hypermath -> Format.fprintf ppf "%s" "Hypermath"
;;

let print_mtlb_source_language ppf = function
  | Mdl_configuration.Mtlb -> Format.fprintf ppf "%s" "Mtlb"
;;

let print_mtlb_target_language ppf = function
  | Mdl_configuration.Octave -> Format.fprintf ppf "%s" "Octave"
  | Mdl_configuration.Matlab -> Format.fprintf ppf "%s" "Matlab"
  | Mdl_configuration.Scicos_host s ->
    Format.fprintf ppf "@[<1>%s@ " "Scicos_host";
    print_simulink_target_language ppf s; Format.fprintf ppf "%,@]"
;;

let print_sime_source_language ppf = function
  | Mdl_configuration.E_simulink -> Format.fprintf ppf "%s" "E_simulink"
;;

let print_sime_target_language ppf = function
  | Mdl_configuration.E_scicos -> Format.fprintf ppf "%s" "E_scicos"
;;

let print_target_language ppf = function
  | Mdl_configuration.Target_simulink s ->
    Format.fprintf ppf "@[<1>%s@ " "Target_simulink";
    print_simulink_target_language ppf s; Format.fprintf ppf "%,@]"
  | Mdl_configuration.Target_mtlb m ->
    Format.fprintf ppf "@[<1>%s@ " "Target_mtlb";
    print_mtlb_target_language ppf m; Format.fprintf ppf "%,@]"
  | Mdl_configuration.Target_sime s ->
    Format.fprintf ppf "@[<1>%s@ " "Target_sime";
    print_sime_target_language ppf s; Format.fprintf ppf "%,@]"
;;

let print_source_language ppf = function
  | Mdl_configuration.Source_simulink s ->
    Format.fprintf ppf "@[<1>%s@ " "Source_simulink";
    print_simulink_source_language ppf s; Format.fprintf ppf "%,@]"
  | Mdl_configuration.Source_mtlb m ->
    Format.fprintf ppf "@[<1>%s@ " "Source_mtlb";
    print_mtlb_source_language ppf m; Format.fprintf ppf "%,@]"
  | Mdl_configuration.Source_sime s ->
    Format.fprintf ppf "@[<1>%s@ " "Source_sime";
    print_sime_source_language ppf s; Format.fprintf ppf "%,@]"
;;

let print_language ppf = function
  | Mdl_configuration.Source_language s ->
    Format.fprintf ppf "@[<1>%s@ " "Source_language";
    print_source_language ppf s; Format.fprintf ppf "%,@]"
  | Mdl_configuration.Target_language t ->
    Format.fprintf ppf "@[<1>%s@ " "Target_language";
    print_target_language ppf t; Format.fprintf ppf "%,@]"
;;

let print_version ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_interface_version ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_interface_name ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_interface_source_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_interface_marshaled_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_implementation_source_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_implementation_marshaled_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_implementation_translated_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_matlab_source_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_matlab_translated_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_mtlb_source_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_mtlb_translated_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_sime_source_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_sime_translated_file_name ppf = function
  | p_e -> Path_print.print_explicit_file_name ppf p_e
;;

let print_configuration ppf = function
  | {
      Mdl_configuration.software_name = s;
      Mdl_configuration.software_version = v;
      Mdl_configuration.interface_version = i;
      Mdl_configuration.verbose = b;
      Mdl_configuration.debug = b0;
      Mdl_configuration.warnings = b1;
      Mdl_configuration.init_path = p_t;
      Mdl_configuration.translator = t_o;
      Mdl_configuration.source_file = p_f_o;
      Mdl_configuration.companion_source_file = p_f_o0;
      Mdl_configuration.target_file = p_f_o1;
      Mdl_configuration.companion_target_file = p_f_o2;
      Mdl_configuration.interface_names = i_l;
      Mdl_configuration.target_language = t_o0;
      Mdl_configuration.source_language = s_o;
      Mdl_configuration.window_width = m_n;
      Mdl_configuration.window_height = n;
      Mdl_configuration.diagram_left_margin = n0;
      Mdl_configuration.diagram_right_margin = n1;
      Mdl_configuration.diagram_bottom_margin = n2;
      Mdl_configuration.default_font = m_f;
      Mdl_configuration.mean_blocks_by_system = n3;
      Mdl_configuration.mean_block_bindings = n4;
      Mdl_configuration.max_block_types = n5;
      Mdl_configuration.mean_block_parameters = n6;
      Mdl_configuration.block_vertical_spacing = n7;
      Mdl_configuration.block_port_width = n8;
      Mdl_configuration.block_port_height = n9;
      Mdl_configuration.block_geometry_magnification = n10;
      Mdl_configuration.not_yet_translated_mark = s0;
      Mdl_configuration.model_target_ident = s1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>software_name =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>software_version =@ "; print_version ppf v;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>interface_version =@ ";
    print_interface_version ppf i; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>verbose =@ "; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>debug =@ ";
    Lib_print.print_bool ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>warnings =@ "; Lib_print.print_bool ppf b1;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>init_path =@ ";
    Path_print.print_t ppf p_t; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>translator =@ ";
    Lib_print.print_Option print_translator ppf t_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>source_file =@ ";
    Lib_print.print_Option Path_print.print_file_name ppf p_f_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>companion_source_file =@ ";
    Lib_print.print_Option Path_print.print_file_name ppf p_f_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>target_file =@ ";
    Lib_print.print_Option Path_print.print_file_name ppf p_f_o1;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>companion_target_file =@ ";
    Lib_print.print_Option Path_print.print_file_name ppf p_f_o2;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>interface_names =@ ";
    Lib_print.print_List print_interface_name ppf i_l;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>target_language =@ ";
    Lib_print.print_Option print_target_language ppf t_o0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>source_language =@ ";
    Lib_print.print_Option print_source_language ppf s_o;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>window_width =@ ";
    Mdl_basics_print.print_natural ppf m_n; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>window_height =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>diagram_left_margin =@ ";
    print_natural ppf n0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>diagram_right_margin =@ ";
    print_natural ppf n1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>diagram_bottom_margin =@ ";
    print_natural ppf n2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>default_font =@ ";
    Mdl_basics_print.print_font ppf m_f; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mean_blocks_by_system =@ ";
    print_natural ppf n3; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mean_block_bindings =@ ";
    print_natural ppf n4; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>max_block_types =@ "; print_natural ppf n5;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mean_block_parameters =@ ";
    print_natural ppf n6; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_vertical_spacing =@ ";
    print_natural ppf n7; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_port_width =@ "; print_natural ppf n8;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_port_height =@ "; print_natural ppf n9;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_geometry_magnification =@ ";
    print_natural ppf n10; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>not_yet_translated_mark =@ ";
    Lib_print.print_quoted_string ppf s0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>model_target_ident =@ ";
    Lib_print.print_quoted_string ppf s1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
