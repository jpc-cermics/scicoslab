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
open Mdl_block_types;;
open Mdl_ast;;
open Mdl_deep_ast;;

(* Explicit version of basic types *)
type explicit_value = deep_value
and explicit_color = deep_color
and explicit_rotation = natural
and explicit_mirror = bool
and explicit_position = deep_position
and explicit_state = deep_state
and explicit_tag = deep_tag
and explicit_zorder = deep_zorder
and explicit_port = deep_port
and explicit_ports = deep_ports
and explicit_ports_description = deep_ports_description
and explicit_placement = deep_placement
and explicit_drop_shadow = bool
and explicit_show_name = bool
and explicit_treat_as_atomic_unit = bool option
and explicit_sid = deep_sid
;;

type explicit_font = {
  explicit_font_name : font_name;
  explicit_font_angle : font_angle;
  explicit_font_size : natural;
  explicit_font_weight : font_weight;
}
;;

type explicit_block_type =
   | Explicit_block_type of block_type
   | Explicit_block_source_type of block_source_type
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
