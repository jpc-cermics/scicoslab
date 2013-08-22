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

open Mdl_basics;;

type version = string;;

type interface_version = string;;

type interface_name = string;;

type interface_source_file_name = Path.file_name;;
type interface_compiled_file_name = Path.file_name;;

type implementation_source_file_name = Path.file_name;;
type implementation_compiled_file_name = Path.file_name;;

type implementation_translated_file_name = Path.file_name;;

type matlab_source_file_name = Path.file_name;;
type matlab_translated_file_name = Path.file_name;;

type mtlb_source_file_name = Path.file_name;;
type mtlb_translated_file_name = Path.file_name;;

type sime_source_file_name = Path.file_name;;
type sime_translated_file_name = Path.file_name;;

type target_language =
  | ScicosLab
  | Nsp
  | Octave
  | Matlab
  | Mtlb
  | Hypermath
  | Scicos_mbd
  | Simulink_mbd
;;

type translator =
  | T_mdl
  | T_mtlb
  | T_sime
;;

type configuration = {

          software_name : string;
          software_version : version;
          interface_version : interface_version;

  mutable verbose : bool;
  mutable debug : bool;
  mutable warnings : bool;

  mutable init_path : Path.t;

  mutable translator : translator;

  mutable source_file : Path.file_name option;
  mutable companion_source_file : Path.file_name option;

  mutable target_file : Path.file_name option;
  mutable companion_target_file : Path.file_name option;

(*
          interface_source_file_suffix : Path.file_suffix;
          interface_compiled_file_suffix : Path.file_suffix;

          implementation_source_file_suffix : Path.file_suffix;
          implementation_compiled_file_suffix : Path.file_suffix;
*)

          pervasives_name : interface_name;

  mutable interface_source_files : Path.file_name list;

  mutable target_language : target_language;
  mutable target_language_source_file_suffix : Path.file_suffix;

  mutable window_width : natural;
  mutable window_height : natural;

  mutable diagram_left_margin : natural;
  mutable diagram_right_margin : natural;
  mutable diagram_bottom_margin : natural;

  mutable default_font : Mdl_basics.font;

          mean_block_bindings : Mdl_basics.natural;
          max_block_types : natural;
          mean_block_parameters : natural;

  mutable block_vertical_spacing : natural;
  mutable block_port_width : natural;
  mutable block_port_height : natural;
  mutable block_geometry_magnification : natural;

  mutable not_yet_translated_mark : string;

  mutable model_target_ident : string;
}
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
