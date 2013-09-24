(***********************************************************************)
(*                                                                     *)
(*                           Simport                                   *)
(*                                                                     *)
(*          Pierre Weis, INRIA Rocquencourt                            *)
(*                                                                     *)
(*  Copyright 2010-2013,                                               *)
(*  Institut National de Recherche en Informatique et en Automatique.  *)
(*  All rights reserved.                                               *)
(*                                                                     *)
(*  This file is distributed under the terms of the BSD License.       *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

open Mdl_basics;;

type version = string;;

type interface_version = string;;

type interface_name = string;;

type interface_source_file_name = Path.explicit_file_name;;
type interface_marshaled_file_name = Path.explicit_file_name;;

type implementation_source_file_name = Path.explicit_file_name;;
type implementation_marshaled_file_name = Path.explicit_file_name;;

type implementation_translated_file_name = Path.explicit_file_name;;

type matlab_source_file_name = Path.explicit_file_name;;
type matlab_translated_file_name = Path.explicit_file_name;;

type mtlb_source_file_name = Path.explicit_file_name;;
type mtlb_translated_file_name = Path.explicit_file_name;;

type sime_source_file_name = Path.explicit_file_name;;
type sime_translated_file_name = Path.explicit_file_name;;

type target_language =
  | ScicosLab
  | Nsp
  | Octave
  | Matlab
  | Mtlb
  | Hypermath
  | E_scicos
  | E_simulink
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

  mutable translator : translator option;

  mutable source_file : Path.file_name option;
  mutable companion_source_file : Path.file_name option;

  mutable target_file : Path.file_name option;
  mutable companion_target_file : Path.file_name option;

  mutable interface_names : interface_name list;

  mutable target_language : target_language option;
(*  mutable target_language_source_file_suffix : Path.file_suffix;*)

  mutable window_width : Mdl_basics.natural;
  mutable window_height : natural;

  mutable diagram_left_margin : natural;
  mutable diagram_right_margin : natural;
  mutable diagram_bottom_margin : natural;

  mutable default_font : Mdl_basics.font;

          mean_blocks_by_system : natural;
          mean_block_bindings : natural;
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
