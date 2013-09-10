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

(** From explicit syntax with splitting blocks and Scicos-style lines,
   to real Scicoslab code.
*)

open Mdl_deep_ast;;
open Instructions;;
open Genr_utils;;

let not_yet_translated_block_name = "Not Yet Translated Simulink block";;
let not_yet_translated_block_type =
  Mdl_basics_explicit_ast.Explicit_block_source_type
    not_yet_translated_block_name
;;

let unknown_block_name = "Unknown Simulink block";;
let unknown_block_type =
  Mdl_basics_explicit_ast.Explicit_block_source_type
    unknown_block_name
;;

let not_yet_translated_block_mark =
  Configuration.get_not_yet_translated_mark ()
;;

let diagram_left_margin =
  float (Configuration.get_diagram_left_margin ())
;;
let diagram_right_margin =
  float (Configuration.get_diagram_right_margin ())
;;
let diagram_bottom_margin =
  float (Configuration.get_diagram_bottom_margin ())
;;
let block_vertical_spacing =
  float (Configuration.get_block_vertical_spacing ())
;;

let block_port_size = {
  ss_w = float (Configuration.get_block_port_width ());
  ss_h = float (Configuration.get_block_port_height ());
}
;;

let window_size = {
   ss_w = float (Configuration.get_window_width ());
   ss_h = float (Configuration.get_window_height ());
}
;;

let scicos_font_value _ = Deep_string "2";;
(*
let scicos_font_size explicit_font =
  explicit_font.explicit_font_size
;;
*)
let scicos_font_size _ = Deep_string "4";;

let scicos_rgb r g b =

  let r = float_of_int r /. 255.0
  and g = float_of_int g /. 255.0
  and b = float_of_int b /. 255.0 in

  Sc { red = r; green = g; blue = b; }
;;

let scicos_color = function
  | Deep_black -> (* 1 *)
    scicos_rgb 0 0 0
  | Deep_blue -> (* 2 *)
    scicos_rgb 0 0 255
  | Deep_green -> (* 3 *)
    scicos_rgb 0 255 0
  | Deep_cyan -> (* 4 *)
    scicos_rgb 0 255 255
  | Deep_red -> (* 5 *)
    scicos_rgb 255 0 0
  | Deep_yellow -> (* 7 *)
    scicos_rgb 255 255 0
  | Deep_white -> (* 8 *)
    scicos_rgb 255 255 255
  | Deep_darkblue -> (* 9 *)
    scicos_rgb 0 0 0x8b
  | Deep_lightblue -> (* 12 *)
    scicos_rgb 0xad 0xd8 0xe6
  | Deep_darkgreen -> (* 13 *)
    scicos_rgb 0 0x64 0
  | Deep_lightgreen -> (* 15 *)
    scicos_rgb 0x90 0xee 0x90
  | Deep_magenta -> (* 19 *)
    scicos_rgb 255 0 255
  | Deep_darkred -> (* 20 *)
    scicos_rgb 0x8b 0 0
  | Deep_lightred -> (* 21 *)
    scicos_rgb 0xff 0x47 0x4c
  | Deep_orange -> (* 27 *)
    scicos_rgb 0xFF 0xA5 0
  | Deep_grey -> (* 33 *)
    scicos_rgb 0xBE 0xBE 0xBE
  | Deep_lightgrey -> (* 33 *)
    scicos_rgb 0xD3 0xD3 0xD3
  | Deep_darkgrey -> (* 33 *)
    scicos_rgb 0xA9 0xA9 0xA9
  | Deep_rgb rgb_color -> Sc rgb_color
;;

let rec scicoslab_string_of_deep_value = function
  | Deep_bool b -> if b then "1" else "0"
  | Deep_string s -> s
  | Deep_float fs -> fs
  | Deep_int is -> is
  | Deep_ident id -> id
  | Deep_bindings bds ->
    Printf.sprintf
      "list (%s)"
      (String.concat "; " (List.map scicoslab_deep_binding bds))
  | Deep_vector dv ->
    String.concat "" (List.map scicoslab_string_of_deep_value dv)
  | Deep_matrix _ -> assert false

and scicoslab_deep_binding bdg =
  Printf.sprintf "%S, %s"
    bdg.Binding.bound_ident
    (scicoslab_string_of_deep_value bdg.Binding.bound_value)
;;

let scicoslab_value_of_deep_value = function
  | Deep_bool b -> Ss (if b then "1" else "0")
  | Deep_string s -> Ss (Printf.sprintf "\'%s\'" s)
  | Deep_float fs -> Ss fs
  | Deep_int is -> Ss is
  | Deep_ident id -> Ss id
  | Deep_bindings bds ->
    Ss (
      Printf.sprintf
        "list (%s)"
        (String.concat "; " (List.map scicoslab_deep_binding bds)))
  | Deep_vector dv ->
    Ss (String.concat "" (List.map scicoslab_string_of_deep_value dv))
  | Deep_matrix _ -> assert false
;;

(*
let matlab_script_of_name =

  let correct_string accu s =

    let lim = String.length s - 1 in

    let rec loop i =
      if i <= lim then
        (begin
          match s.[i] with
          | '\'' -> Buffer.add_string accu "\'\'"
          | '\n' -> Buffer.add_string accu "\\n"
          | c -> Buffer.add_char accu c
         end;
         loop (i + 1)) in

      loop 0 in

  (fun s ->
   let accu = Buffer.create (String.length s + 2) in
   Buffer.add_char accu '\'';
   correct_string accu s;
   Buffer.add_char accu '\'';
   Buffer.contents accu)
;;
*)

let scicos_evaluation_context ebp_table =
  let evaluation_context = Hash_table.values ebp_table in
  List.map
    (fun bdg ->
     (Genr_utils.scicoslab_ident bdg.Binding.bound_ident,
      Sv (scicoslab_string_of_deep_value bdg.Binding.bound_value)))
    evaluation_context
;;

type block_name = string
and block_tag = scicoslab_block_tag_ident
and translation_table = {
  mutable tag_count : int;
  mutable diagram_count : int;
  mutable block_count : int;
  mutable diagram_ident : scicoslab_diagram_ident;
  mutable block_ident : scicoslab_block_ident;
          table : (block_name, block_tag) Hashtbl.t;
}
;;

let new_translation_table () = {
  tag_count = 0;
  diagram_count = 0;
  block_count = 0;
  diagram_ident = scicoslab_diagram_ident "scsm";
  block_ident = scicoslab_block_ident "blk";
  table = Hashtbl.create 17;
}
;;

let get_diagram_ident table = table.diagram_ident;;
let get_block_ident table = table.block_ident;;
let get_block_tag translation_table block_name =
  let tbl = translation_table.table in
  if Hashtbl.mem tbl block_name
  then Hashtbl.find tbl block_name else
  Genr_block.translation_error
    (Printf.sprintf
       "block tag table: Simulink block %S has no associated \
        tag identifier." block_name)
;;

let set_diagram_ident table =
  let count = table.diagram_count in
  let name =
    if count = 0 then "scsm" else
    Printf.sprintf "scsm%d" (count - 1) in
  let diagram_ident = scicoslab_diagram_ident name in
  table.diagram_ident <- diagram_ident;
  diagram_ident;
;;

let set_block_ident table =
  let count = table.block_count in
  let name =
    if count = 0 then "blk" else
    Printf.sprintf "blk%d" (count - 1) in
  let block_ident = scicoslab_block_ident name in
  table.block_ident <- block_ident;
  block_ident
;;

let set_block_tag translation_table block_name block_tag =
(*prerr_endline (Printf.sprintf "Adding %S in the tag table" block_name);*)
  let tbl = translation_table.table in
  if Hashtbl.mem tbl block_name then
    Say.fatal_error (
      Printf.sprintf
        "block tag table: attempt to store %S twice" block_name);
  Hashtbl.add tbl block_name block_tag
;;

let new_diagram_ident table =
  let count = table.diagram_count in
  table.diagram_count <- count + 1;
  set_diagram_ident table
;;

let new_block_ident table =
  let count = table.block_count in
  table.block_count <- count + 1;
  set_block_ident table
;;

let new_block_tag table =
  let count = table.tag_count in
  table.tag_count <- count + 1;
  let tag =
    if count = 0 then "block_tag" else
    Printf.sprintf "block_tag%d" (count - 1) in
  scicoslab_block_tag_ident tag
;;

let genr_table = new_translation_table ();;
let reset_genr_table =
  let reset_translation_table translation_table table =
    translation_table.tag_count <- table.tag_count;
    translation_table.diagram_count <- table.diagram_count;
    translation_table.block_count <- table.block_count;
    ignore (set_diagram_ident translation_table);
    ignore (set_block_ident translation_table);
    Hashtbl.clear translation_table.table in
  reset_translation_table genr_table
;;

let new_genr_diagram_ident () = new_diagram_ident genr_table;;
let new_genr_block_ident () = new_block_ident genr_table;;

let add_block translation_table diagram_id block_id block_name =
  let block_tag = new_block_tag translation_table in
  set_block_tag translation_table block_name block_tag;
  Add_block (diagram_id, block_tag, block_id)
;;

let add_dummy_block translation_table diagram_id block_id =
  let block_tag = new_block_tag translation_table in
  Add_block (diagram_id, block_tag, block_id)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
