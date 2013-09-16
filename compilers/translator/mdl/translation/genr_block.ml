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

open Mdl_basics_explicit_ast
open Mdl_implementation_explicit_ast
open Instructions
;;

let translation_error mesg =
  Say.fatal_error (Printf.sprintf "Translation: %s" mesg)
;;

type genr_info = {
  block_arguments : explicit_binding_table;
  block_bindings : explicit_binding_table;
  block_ports_description : explicit_ports_description;
  block_explicit_type : explicit_block_type;
  block_explicit_name : explicit_block_name;
}
;;

type block_translator = scicoslab_block_ident -> genr_info -> code;;

let translator_table =
  (Hashtbl.create 273 :
   (explicit_block_type, block_translator) Hash_table.t)
;;

let add_translator explicit_block_type block_translator =
  if Hashtbl.mem translator_table explicit_block_type then
    translation_error
      (Printf.sprintf
         "Multiple definition of translator for block %s"
         (Mdl_basics_to_explicit_ast.string_of_explicit_block_type
            explicit_block_type)) else
  Hashtbl.add translator_table explicit_block_type block_translator
;;

let find_translator explicit_block_type =
  Hashtbl.find translator_table explicit_block_type
;;

let block_identity genr_info =
  let block_type = genr_info.block_explicit_type in
  let block_name = genr_info.block_explicit_name in
  Printf.sprintf "block %s, with type %s"
    block_name
    (Mdl_basics_to_explicit_ast.name_of_explicit_block_type block_type)
;;

let print_block_identity ppf genr_info =
  Format.fprintf ppf "%s" (block_identity genr_info)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
