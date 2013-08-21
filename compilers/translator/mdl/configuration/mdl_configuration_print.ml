(* Beginning of ocamlprintc-3.3+dev4 generated code *)

open Mdl_basics_print;;

let print_version ppf = function | s -> Lib_print.print_quoted_string ppf s
;;

let print_interface_version ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_interface_name ppf = function
  | s -> Lib_print.print_quoted_string ppf s
;;

let print_interface_source_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_interface_compiled_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_implementation_source_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_implementation_compiled_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_implementation_translated_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_matlab_source_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_matlab_translated_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_mtlb_source_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_mtlb_translated_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_simulink_expression_source_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_simulink_expression_translated_file_name ppf = function
  | p_f -> Path_print.print_file_name ppf p_f
;;

let print_target_language ppf = function
  | Mdl_configuration.ScicosLab -> Format.fprintf ppf "%s" "ScicosLab"
  | Mdl_configuration.Nsp -> Format.fprintf ppf "%s" "Nsp"
  | Mdl_configuration.Octave -> Format.fprintf ppf "%s" "Octave"
  | Mdl_configuration.Matlab -> Format.fprintf ppf "%s" "Matlab"
  | Mdl_configuration.Mtlb -> Format.fprintf ppf "%s" "Mtlb"
  | Mdl_configuration.Hypermath -> Format.fprintf ppf "%s" "Hypermath"
  | Mdl_configuration.Scicos_mbd -> Format.fprintf ppf "%s" "Scicos_mbd"
  | Mdl_configuration.Simulink_mbd -> Format.fprintf ppf "%s" "Simulink_mbd"
;;

let print_configuration ppf = function
  | {
      Mdl_configuration.pervasives_name = i;
      Mdl_configuration.interface_source_files = p_f_l;
      Mdl_configuration.init_path = p_t;
      Mdl_configuration.verbose = b;
      Mdl_configuration.debug = b0;
      Mdl_configuration.warnings = b1;
      Mdl_configuration.software_name = s;
      Mdl_configuration.software_version = v;
      Mdl_configuration.interface_version = i0;
      Mdl_configuration.interface_source_file_suffix = p_f;
      Mdl_configuration.interface_compiled_file_suffix = p_f0;
      Mdl_configuration.implementation_source_file_suffix = p_f1;
      Mdl_configuration.implementation_compiled_file_suffix = p_f2;
      Mdl_configuration.matlab_source_file_suffix = p_f3;
      Mdl_configuration.mtlb_source_file_suffix = p_f4;
      Mdl_configuration.simulink_expression_source_file_suffix = p_f5;
      Mdl_configuration.source_file = p_f6;
      Mdl_configuration.target_file = p_f7;
      Mdl_configuration.matlab_source_file = p_f8;
      Mdl_configuration.mtlb_source_file = p_f9;
      Mdl_configuration.target_language = t;
      Mdl_configuration.target_language_source_file_suffix = p_f10;
      Mdl_configuration.window_width = n;
      Mdl_configuration.window_height = n0;
      Mdl_configuration.diagram_left_margin = n1;
      Mdl_configuration.diagram_right_margin = n2;
      Mdl_configuration.diagram_bottom_margin = n3;
      Mdl_configuration.default_font = m_f;
      Mdl_configuration.mean_block_bindings = m_n;
      Mdl_configuration.max_block_types = n4;
      Mdl_configuration.mean_block_parameters = n5;
      Mdl_configuration.block_vertical_spacing = n6;
      Mdl_configuration.block_port_width = n7;
      Mdl_configuration.block_port_height = n8;
      Mdl_configuration.block_geometry_magnification = n9;
      Mdl_configuration.not_yet_translated_mark = s0;
      Mdl_configuration.model_target_ident = s1;
    } ->
    Format.fprintf ppf "%,@[<1>{@,";
    Format.fprintf ppf "%,@[<1>pervasives_name =@ ";
    print_interface_name ppf i; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>interface_source_files =@ ";
    Lib_print.print_List Path_print.print_file_name ppf p_f_l;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>init_path =@ ";
    Path_print.print_t ppf p_t; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>verbose =@ "; Lib_print.print_bool ppf b;
    Format.fprintf ppf "%,;@]@ "; Format.fprintf ppf "%,@[<1>debug =@ ";
    Lib_print.print_bool ppf b0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>warnings =@ "; Lib_print.print_bool ppf b1;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>software_name =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>software_version =@ "; print_version ppf v;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>interface_version =@ ";
    print_interface_version ppf i0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>interface_source_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>interface_compiled_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>implementation_source_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>implementation_compiled_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>matlab_source_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f3; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mtlb_source_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f4; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>simulink_expression_source_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f5; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>source_file =@ ";
    Path_print.print_file_name ppf p_f6; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>target_file =@ ";
    Path_print.print_file_name ppf p_f7; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>matlab_source_file =@ ";
    Path_print.print_file_name ppf p_f8; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mtlb_source_file =@ ";
    Path_print.print_file_name ppf p_f9; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>target_language =@ ";
    print_target_language ppf t; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>target_language_source_file_suffix =@ ";
    Path_print.print_file_suffix ppf p_f10; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>window_width =@ "; print_natural ppf n;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>window_height =@ "; print_natural ppf n0;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>diagram_left_margin =@ ";
    print_natural ppf n1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>diagram_right_margin =@ ";
    print_natural ppf n2; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>diagram_bottom_margin =@ ";
    print_natural ppf n3; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>default_font =@ ";
    Mdl_basics_print.print_font ppf m_f; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mean_block_bindings =@ ";
    Mdl_basics_print.print_natural ppf m_n; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>max_block_types =@ "; print_natural ppf n4;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>mean_block_parameters =@ ";
    print_natural ppf n5; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_vertical_spacing =@ ";
    print_natural ppf n6; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_port_width =@ "; print_natural ppf n7;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_port_height =@ "; print_natural ppf n8;
    Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>block_geometry_magnification =@ ";
    print_natural ppf n9; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>not_yet_translated_mark =@ ";
    Lib_print.print_quoted_string ppf s0; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@[<1>model_target_ident =@ ";
    Lib_print.print_quoted_string ppf s1; Format.fprintf ppf "%,;@]@ ";
    Format.fprintf ppf "%,@,}@]"
;;

(* End of ocamlprintc-3.3+dev4 generated code *)
