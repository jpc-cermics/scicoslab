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

open Mdl_configuration;;

type error =
  | Fatal_error of string
;;

exception Error of error;;

let fatal_error s = raise (Error (Fatal_error s));;

let print_version v = Format.fprintf Format.std_formatter "%s" v;;
let print_interface_version = print_version;;

let mdl_translator_name = "simport";;
let mdl_translator_version = "0.1.0";;
let mdl_interface_version = "1.0.0";;

let builtin_font = {
  Mdl_basics.font_name = "Helvetica";
  font_angle = "normal";
  font_size = 10;
  font_weight = "normal";
}
;;

let interface_source_file_suffix = ".mdi"
and interface_compiled_file_suffix = ".mdio"
and implementation_source_file_suffix = ".mdl"
and implementation_compiled_file_suffix = ".mdlo"
;;

let nsp_source_file_suffix = ".nsp"
and scicoslab_source_file_suffix = ".sci"
and matlab_source_file_suffix = ".m"
and mtlb_source_file_suffix = ".mtlb"
and octave_source_file_suffix = ".oct"
and hypermath_source_file_suffix = ".hml"
and scicos_mbd_source_file_suffix = ".hml"
and simulink_expression_source_file_suffix = ".sime"
;;

let target_suffix = function
  | ScicosLab -> scicoslab_source_file_suffix
  | Nsp -> nsp_source_file_suffix
  | Octave -> octave_source_file_suffix
  | Matlab -> matlab_source_file_suffix
  | Mtlb -> mtlb_source_file_suffix
  | Hypermath -> hypermath_source_file_suffix
  | Scicos_mbd -> scicos_mbd_source_file_suffix
  | Simulink_mbd -> simulink_expression_source_file_suffix
;;

let add_suffix fname suffix = fname ^ suffix;;

let pervasives_name = "mdl_pervasives";;
let pervasives_interface_source_file_name =
  add_suffix pervasives_name interface_source_file_suffix
;;

(*
let pervasives_interface_compiled_file_name =
  add_suffix pervasives_name interface_compiled_file_suffix
;;
*)

(** Builtins *)
let builtin_interface_source_files = [
  pervasives_interface_source_file_name;
];;

let builtin_path = ["."];;

let builtin_source_file = "-";;
let builtin_target_file = "-";;

let builtin_mean_block_bindings = 7
and builtin_mean_block_types = 101
and builtin_mean_block_parameters = 3
;;

let builtin_target_language = ScicosLab;;

let conf = {
  Mdl_configuration.
  pervasives_name = pervasives_name;
  interface_source_files = builtin_interface_source_files;
  init_path = builtin_path;

  verbose = false;
  debug = false;
  warnings = true;

  software_name = mdl_translator_name;
  software_version = mdl_translator_version;
  interface_version = mdl_interface_version;

  interface_source_file_suffix = interface_source_file_suffix;
  interface_compiled_file_suffix = interface_compiled_file_suffix;

  implementation_source_file_suffix = implementation_source_file_suffix;
  implementation_compiled_file_suffix = implementation_compiled_file_suffix;

  matlab_source_file_suffix = matlab_source_file_suffix;
  mtlb_source_file_suffix = mtlb_source_file_suffix;
  simulink_expression_source_file_suffix = simulink_expression_source_file_suffix;

  source_file = builtin_source_file;
  target_file = builtin_target_file;

  matlab_source_file = builtin_source_file;
  mtlb_source_file = builtin_source_file;

  target_language = builtin_target_language;
  target_language_source_file_suffix = target_suffix builtin_target_language;

  window_width = 1920;
  window_height = 1200;

  diagram_left_margin = 10;
  diagram_right_margin = 450;
  diagram_bottom_margin = 10;

  default_font = builtin_font;

  mean_block_bindings = builtin_mean_block_bindings;
  max_block_types = builtin_mean_block_types;
  mean_block_parameters = builtin_mean_block_parameters;

  block_vertical_spacing = 50;
  block_port_width = 15;
  block_port_height = 10;
  block_geometry_magnification = 100;

  not_yet_translated_mark = "?";

  model_target_ident = "scsm";
}
;;

let get_target_language () = conf.target_language;;
let set_target_language lang =
  let lang =
    match lang with
    | "scicoslab" | "ScicosLab" | "Scicoslab" -> ScicosLab
    | "nsp" | "Nsp" | "NSP" -> Nsp
    | "matlab" | "Matlab" -> Matlab
    | "octave" | "Octave" -> Octave
    | "hypermath" | "Hypermath" -> Hypermath
    | "scicos-expression" | "scicos_embedded" | "Scicos" -> Scicos_mbd
    | "simulink-expression" | "simulink_embedded" | "Simulink" -> Simulink_mbd
    | lang ->
      fatal_error (
        Printf.sprintf "target language %S is not (yet) supported" lang
      ) in
  conf.target_language <- lang;
  conf.target_language_source_file_suffix <- target_suffix lang
;;

let get_interface_source_files () = conf.interface_source_files;;
let add_interface_source_file fname =
  conf.interface_source_files <- fname :: conf.interface_source_files
;;

let get_init_path () = conf.init_path;;
let set_init_path p = conf.init_path <- p;;

let set_verbose, get_verbose =
  (fun () -> conf.verbose <- true),
  (fun () -> conf.verbose)
;;

let set_debug, get_debug =
  (fun () -> conf.debug <- true),
  (fun () -> conf.debug)
;;

let set_warnings, get_warnings =
  (fun () -> conf.warnings <- true),
  (fun () -> conf.warnings)
;;

let set_no_warnings, get_no_warnings =
  (fun () -> conf.warnings <- false),
  (fun () -> not conf.warnings)
;;

let set_default_font, get_default_font =
  (fun fnt -> conf.default_font <- fnt),
  (fun () -> conf.default_font)
;;

let set_parsing_debug () = ignore (Parsing.set_trace true);;

let get_software_name () = conf.software_name;;
let get_software_version () = conf.software_version;;
let get_interface_version () = conf.interface_version;;

let set_source_file fname =
  conf.source_file <- fname;
  let tgt_file = conf.target_file in
  if fname = tgt_file && tgt_file <> "-" then
    fatal_error
      (Printf.sprintf "target file \"%s\" would overwrite source file \"%s\""
         tgt_file fname)
;;

let get_source_file () = conf.source_file;;

let set_target_file fname =
  conf.target_file <- fname;
  let src_file = conf.source_file in
  if fname = src_file && src_file <> "-" then
    fatal_error
      (Printf.sprintf "target file \"%s\" would overwrite source file \"%s\""
         fname src_file)
;;
let get_target_file () = conf.target_file;;

let set_matlab_source_file fname = conf.matlab_source_file <- fname;;
let get_matlab_source_file () = conf.matlab_source_file;;

let set_mtlb_source_file fname = conf.mtlb_source_file <- fname;;
let get_mtlb_source_file () = conf.mtlb_source_file;;

let set_model_target_ident s = conf.model_target_ident <- s;;

let get_mean_block_bindings () = conf.mean_block_bindings;;
let get_max_block_types () = conf.max_block_types;;
let get_mean_block_parameters () = conf.mean_block_parameters;;

let get_window_width () = conf.window_width;;
let get_window_height () = conf.window_height;;

let get_diagram_left_margin () = conf.diagram_left_margin;;
let get_diagram_right_margin () = conf.diagram_right_margin;;
let get_diagram_bottom_margin () = conf.diagram_bottom_margin;;
let get_block_vertical_spacing () = conf.block_vertical_spacing;;

let get_block_port_width () = conf.block_port_width;;
let get_block_port_height () = conf.block_port_height;;
let get_block_geometry_magnification () = conf.block_geometry_magnification;;
let set_block_port_width w = conf.block_port_width <- w;;
let set_block_port_height h = conf.block_port_height <- h;;
let set_block_geometry_magnification m =
  conf.block_geometry_magnification <- m
;;

let get_not_yet_translated_mark () = conf.not_yet_translated_mark;;

let get_model_target_ident () = conf.model_target_ident;;

let get_pervasives_name () = conf.pervasives_name;;

let get_interface_source_file_suffix () =
  conf.interface_source_file_suffix
;;
let get_interface_compiled_file_suffix () =
  conf.interface_compiled_file_suffix
;;
let get_implementation_source_file_suffix () =
  conf.implementation_source_file_suffix
;;
let get_matlab_source_file_suffix () =
  conf.matlab_source_file_suffix
;;
let get_mtlb_source_file_suffix () =
  conf.mtlb_source_file_suffix
;;
let get_simulink_expression_source_file_suffix () =
  conf.simulink_expression_source_file_suffix
;;
let get_implementation_compiled_file_suffix () =
  conf.implementation_compiled_file_suffix
;;

let get_target_language_source_file_suffix () =
  conf.target_language_source_file_suffix
;;

(*
let add_interface_source_suffix fname =
  add_suffix fname (get_interface_source_file_suffix ())
;;
let add_interface_compiled_suffix fname =
  add_suffix fname (get_interface_compiled_file_suffix ())
;;
*)

let add_implementation_source_suffix fname =
  add_suffix fname (get_implementation_source_file_suffix ())
;;

(*
let add_implementation_compiled_suffix fname =
  add_suffix fname (get_implementation_compiled_file_suffix ())
;;
*)
let add_target_language_source_file_suffix fname =
  add_suffix fname (get_target_language_source_file_suffix ())
;;
let add_implementation_translated_file_suffix =
  add_target_language_source_file_suffix
;;
let add_matlab_translated_file_suffix =
  add_target_language_source_file_suffix
;;
let add_mtlb_translated_file_suffix =
  add_target_language_source_file_suffix
;;
let add_simulink_expression_translated_file_suffix =
  add_target_language_source_file_suffix
;;

let is_interface_source_file_name fname =
  Filename.check_suffix fname (get_interface_source_file_suffix ())
and is_implementation_source_file_name fname =
  Filename.check_suffix fname (get_implementation_source_file_suffix ())
and is_matlab_source_file_name fname =
  Filename.check_suffix fname (get_matlab_source_file_suffix ())
and is_mtlb_source_file_name fname =
  Filename.check_suffix fname (get_mtlb_source_file_suffix ())
and is_simulink_expression_source_file_name fname =
  Filename.check_suffix fname (get_simulink_expression_source_file_suffix ())
and is_implementation_compiled_file_name fname =
  Filename.check_suffix fname (get_implementation_compiled_file_suffix ())
and is_interface_compiled_file_name fname =
  Filename.check_suffix fname (get_interface_compiled_file_suffix ())
;;

let interface_name fname =
  if is_interface_source_file_name fname then
    Filename.chop_suffix fname (get_interface_source_file_suffix ()) else
  failwith (Printf.sprintf "%s is not a valid interface file name" fname)
;;

let interface_source_file_name fname =
  if is_interface_source_file_name fname then Path.find fname else
  Path.find (add_suffix fname (get_interface_source_file_suffix ()))
;;

(*
let interface_compiled_file_name fname =
  if is_interface_compiled_file_name fname then Path.find fname else
  Path.find (add_interface_compiled_suffix fname)
;;
*)

let implementation_name fname =
  if is_implementation_source_file_name fname then
    (Filename.chop_suffix fname implementation_source_file_suffix) else
  failwith (Printf.sprintf "%s is not a valid implementation file name" fname)
;;

let implementation_source_file_name fname =
  if is_implementation_source_file_name fname then Path.find fname else
  Path.find (add_implementation_source_suffix fname)
;;

(*
let implementation_compiled_file_name fname =
  if is_implementation_compiled_file_name fname then Path.find fname else
  Path.find (add_implementation_compiled_suffix fname)
;;
*)

let implementation_translated_file_name fname =
  if is_implementation_source_file_name fname then
    add_implementation_translated_file_suffix
      (Filename.chop_suffix fname implementation_source_file_suffix) else
  if is_implementation_compiled_file_name fname then
    add_implementation_translated_file_suffix
      (Filename.chop_suffix fname implementation_compiled_file_suffix) else
  failwith (Printf.sprintf "%s is not a valid implementation file name" fname)
;;

let matlab_translated_file_name fname =
  let target = get_target_file () in 
  if target = "-" then 
    let target1 = 
      if is_matlab_source_file_name fname then
        add_matlab_translated_file_suffix
          (Filename.chop_suffix fname matlab_source_file_suffix) else
        failwith (Printf.sprintf
          "%s is not a valid matlab source file name" fname) in
    if fname = target1 then 
      fatal_error (Printf.sprintf
        "target file \"%s\" would overwrite source file \"%s\""
        target1 fname)
    else target1
  else target 
;;

let mtlb_translated_file_name fname =
  if is_mtlb_source_file_name fname then
    add_mtlb_translated_file_suffix
      (Filename.chop_suffix fname mtlb_source_file_suffix) else
    failwith (Printf.sprintf
      "%s is not a valid mtlb source file name" fname)
;;

let simulink_expression_translated_file_name fname =
  if is_simulink_expression_source_file_name fname then
    add_simulink_expression_translated_file_suffix
      (Filename.chop_suffix fname simulink_expression_source_file_suffix) else
  failwith (Printf.sprintf "%s is not a valid simulink_expression source file name" fname)
;;

let interface_compiled_file_name fname =
  add_suffix
    (Filename.chop_suffix fname conf.interface_source_file_suffix)
    conf.interface_compiled_file_suffix
;;

let implementation_compiled_file_name fname =
  add_suffix
    (Filename.chop_suffix fname conf.implementation_source_file_suffix)
    conf.implementation_compiled_file_suffix
;;

let report_error ppf = function
  | Fatal_error s ->
    let soft = get_software_name () in
    Format.fprintf ppf
      "@[<v 5>%s: fatal error %s@]@." soft s
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
