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

type error =
   | Fatal_error of string
;;

exception Error of error;;

val report_error : Format.formatter -> error -> unit
;;

(*val print_version : Format.formatter -> version -> unit;;*)
val print_version : Mdl_configuration.version -> unit;;
val print_interface_version : Mdl_configuration.interface_version -> unit;;

(*val get_pervasives_name : unit -> Mdl_configuration.interface_name;;
val get_pervasives_source_file_name : unit -> Mdl_configuration.interface_source_file_name;;
val get_pervasives_compiled_file_name : unit -> Mdl_configuration.interface_compiled_file_name;;*)

val get_target_language : unit -> Mdl_configuration.target_language;;
val set_target_language : string -> unit;;

val translator_of_source_file_suffix :
  Path.file_suffix -> Mdl_configuration.translator option
;;
val target_file_suffix_of_translator :
  Mdl_configuration.translator -> Path.file_suffix
;;

val get_translator : unit -> Mdl_configuration.translator;;
val set_translator : string -> unit;;

val get_interface_names : unit -> Mdl_configuration.interface_name list;;
val add_interface_name : Mdl_configuration.interface_name -> unit;;

val add_mdl_pervasives_interface_name : unit -> unit;;

val set_verbose : unit -> unit;;
val get_verbose : unit -> bool;;

val set_debug : unit -> unit;;
val get_debug : unit -> bool;;

val set_no_warnings : unit -> unit;;
val get_no_warnings : unit -> bool;;

val set_warnings : unit -> unit;;
val get_warnings : unit -> bool;;

val set_parsing_debug : unit -> unit;;

val set_source_file : Path.file_name -> unit;;
val get_source_file : unit -> Path.file_name;;

val set_companion_source_file : Path.file_name -> unit;;
val get_companion_source_file : unit -> Path.file_name;;

val set_target_file : Path.file_name -> unit;;
val get_target_file : unit -> Path.file_name;;

val set_companion_target_file : Path.file_name -> unit;;
val get_companion_target_file : unit -> Path.file_name;;

val mdl_interface_name : Path.file_name -> Path.file_name;;

(*
val mdl_interface_source_file_name :
  Path.file_name -> Mdl_configuration.interface_source_file_name
;;
*)
val mdl_interface_compiled_file_name :
  Path.file_name -> Mdl_configuration.interface_compiled_file_name
;;

val mdl_implementation_name : Path.file_name -> Path.file_name;;

(*
val mdl_implementation_source_file_name :
  Path.file_name -> Mdl_configuration.implementation_source_file_name
;;
*)

val mdl_implementation_compiled_file_name :
  Path.file_name -> Mdl_configuration.implementation_compiled_file_name
;;
val mdl_implementation_translated_file_name :
  Mdl_configuration.implementation_source_file_name ->
  Mdl_configuration.implementation_translated_file_name
;;

val mtlb_translated_file_name :
  Mdl_configuration.mtlb_source_file_name ->
  Mdl_configuration.mtlb_translated_file_name
;;

val sime_translated_file_name :
  Mdl_configuration.sime_source_file_name ->
  Mdl_configuration.sime_translated_file_name
;;

val is_mdl_interface_source_file_name : Path.file_name -> bool;;
val is_mdl_implementation_source_file_name : Path.file_name -> bool;;
val is_mdl_companion_source_file_name : Path.file_name -> bool;;
val is_matlab_source_file_name : Path.file_name -> bool;;
val is_mtlb_source_file_name : Path.file_name -> bool;;
val is_sime_source_file_name : Path.file_name -> bool;;

val is_mdl_implementation_compiled_file_name : Path.file_name -> bool;;
val is_mdl_interface_compiled_file_name : Path.file_name -> bool;;

val set_default_font : Mdl_basics.font -> unit;;
val get_default_font : unit -> font;;

val get_software_name : unit -> string;;
val get_software_version : unit -> Mdl_configuration.version;;
val get_interface_version : unit -> Mdl_configuration.interface_version;;

val get_init_path : unit -> Path.t;;
val set_init_path : Path.t -> unit;;

val get_window_width : unit -> natural;;
val get_window_height : unit -> natural;;

val get_diagram_left_margin : unit -> natural;;
val get_diagram_right_margin : unit -> natural;;
val get_diagram_bottom_margin : unit -> natural;;
val get_block_vertical_spacing : unit -> natural;;

val set_block_port_width : natural -> unit;;
val set_block_port_height : natural -> unit;;
val set_block_geometry_magnification : natural -> unit;;
val get_block_port_width : unit -> natural;;
val get_block_port_height : unit -> natural;;
val get_block_geometry_magnification : unit -> natural;;

val get_not_yet_translated_mark : unit -> string;;

val set_model_target_ident : string -> unit;;
val get_model_target_ident : unit -> string;;

(** Internal usage. *)
val get_mean_block_bindings : unit -> Mdl_basics.natural;;
val get_max_block_types : unit -> natural;;
val get_mean_block_parameters : unit -> natural;;

val mdl_interface_source_file_suffix : Path.file_suffix
;;
val mdl_implementation_source_file_suffix : Path.file_suffix
;;
val mdl_companion_source_file_suffix : Path.file_suffix
;;

val matlab_source_file_suffix : Path.file_suffix
;;
val mtlb_source_file_suffix : Path.file_suffix
;;
val sime_source_file_suffix : Path.file_suffix
;;

val mdl_interface_compiled_file_suffix : Path.file_suffix
;;
val mdl_implementation_compiled_file_suffix : Path.file_suffix
;;

val init_and_check : unit -> unit;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
