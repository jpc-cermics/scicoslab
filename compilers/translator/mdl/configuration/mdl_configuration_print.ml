(* Beginning of ocamlprintc generated code *)

open Mdl_configuration;;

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


(* $Id: mdl_configuration.mli 4548 2011-04-07 10:10:47Z weis $ *)


open Mdl_basics;;

open Mdl_basics_print;;

let rec print_version = (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_interface_version =
  (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_interface_name =
  (fun ppf s -> Lib_print.print_quoted_string ppf s)
;;

let rec print_configuration ppf = function
  {
    pervasives_name = i;
    interface_source_files = m_f_l;
    implementation_source_files = f_l;
    init_path = p_t;
    verbose = b;
    debug = b0;
    software_name = s;
    software_version = v;
    interface_version = i0;
    interface_source_file_suffix = s0;
    interface_compiled_file_suffix = s1;
    implementation_source_file_suffix = s2;
    implementation_compiled_file_suffix = s3;
    source_file = f;
    target_file = f0;
    window_width = n;
    window_height = n0;
    diagram_left_margin = n1;
    diagram_right_margin = n2;
    diagram_bottom_margin = n3;
    default_font = m_f;
    mean_block_bindings = m_n;
    max_block_types = n4;
    mean_block_parameters = n5;
    block_vertical_spacing = n6;
    block_port_width = n7;
    block_port_height = n8;
    block_geometry_magnification = n9;
    not_yet_translated_mark = s4;
    model_target_ident = s5;
  } ->
    Format.fprintf ppf "@[<1>{";
    Format.fprintf ppf "@[<1>pervasives_name =@ ";
    print_interface_name ppf i; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>interface_source_files =@ ";
    Lib_print.print_List Mdl_basics_print.print_file_name ppf m_f_l;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>implementation_source_files =@ ";
    Lib_print.print_List print_file_name ppf f_l; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>init_path =@ "; Path_print.print_t ppf p_t;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>verbose =@ ";
    Lib_print.print_bool ppf b; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>debug =@ "; Lib_print.print_bool ppf b0;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>software_name =@ ";
    Lib_print.print_quoted_string ppf s; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>software_version =@ "; print_version ppf v;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>interface_version =@ ";
    print_interface_version ppf i0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>interface_source_file_suffix =@ ";
    Lib_print.print_quoted_string ppf s0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>interface_compiled_file_suffix =@ ";
    Lib_print.print_quoted_string ppf s1; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>implementation_source_file_suffix =@ ";
    Lib_print.print_quoted_string ppf s2; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>implementation_compiled_file_suffix =@ ";
    Lib_print.print_quoted_string ppf s3; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>source_file =@ "; print_file_name ppf f;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>target_file =@ ";
    print_file_name ppf f0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>window_width =@ "; print_natural ppf n;
    Format.fprintf ppf ";@]@ "; Format.fprintf ppf "@[<1>window_height =@ ";
    print_natural ppf n0; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>diagram_left_margin =@ "; print_natural ppf n1;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>diagram_right_margin =@ "; print_natural ppf n2;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>diagram_bottom_margin =@ ";
    print_natural ppf n3; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>default_font =@ ";
    Mdl_basics_print.print_font ppf m_f; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>mean_block_bindings =@ ";
    Mdl_basics_print.print_natural ppf m_n; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>max_block_types =@ "; print_natural ppf n4;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>mean_block_parameters =@ ";
    print_natural ppf n5; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_vertical_spacing =@ ";
    print_natural ppf n6; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_port_width =@ "; print_natural ppf n7;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_port_height =@ "; print_natural ppf n8;
    Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>block_geometry_magnification =@ ";
    print_natural ppf n9; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>not_yet_translated_mark =@ ";
    Lib_print.print_quoted_string ppf s4; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@[<1>model_target_ident =@ ";
    Lib_print.print_quoted_string ppf s5; Format.fprintf ppf ";@]@ ";
    Format.fprintf ppf "@,}@]"
;;

(* End of /usr/local/bin/ocamlprintc generated code *)
