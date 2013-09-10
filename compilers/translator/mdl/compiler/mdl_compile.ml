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

(** From MDL interface file to compiled interface file. *)

(** Writing reading compiled files. *)
let write_interface_compiled_file, read_interface_compiled_file =
  (fun fname ast ->
   let oc = Pervasives.open_out_bin fname in
   Marshal.to_channel oc ast [];
   Pervasives.close_out oc),
  (fun fname ->
   let ic = Pervasives.open_in_bin fname in
   let res = Marshal.from_channel ic in
   Pervasives.close_in ic;
   res)
;;

let write_implementation_compiled_file, read_implementation_compiled_file =
  (fun fname ast ->
   let oc = Pervasives.open_out_bin fname in
   Marshal.to_channel oc ast [];
   Pervasives.close_out oc),
  (fun fname ->
   let ic = Pervasives.open_in_bin fname in
   let res = Marshal.from_channel ic in
   Pervasives.close_in ic;
   res)
;;

(** From MDL interface file to compiled interface file. *)
let compile_interface fname =
  let tbl = Mdl_to_explicit_ast.read_mdl_file fname in
  let cfname = Configuration.mdl_interface_compiled_file_name fname in
  write_interface_compiled_file cfname tbl
;;

(** From MDL implementation file to compiled implementation file. *)
let compile_implementation fname =
  let code = Mdl_to_code.read_mdl_file fname in
  let cfname = Configuration.mdl_implementation_compiled_file_name fname in
  write_implementation_compiled_file cfname code
;;

let write_translated_source_file =
  (fun fname code ->
   let oc = Pervasives.open_out fname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     Code_to_target.print_translated_file code;
   Pervasives.close_out oc)
;;

let translate_implementation_compiled_file fname =
  let code = read_implementation_compiled_file fname in
  let tname = Configuration.mdl_implementation_translated_file_name fname in
  write_translated_source_file tname code
;;

let write_companion_translated_source_file =
  (fun fname src_fname ->
   let oc = Pervasives.open_out fname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     M_to_target.print src_fname;
   Pervasives.close_out oc)
;;

let translate_companion_source_file src_fname =
  let cfname = Configuration.get_companion_target_file () in
  write_companion_translated_source_file cfname src_fname
;;

let translate_mtlb_source_file src_fname =
  let cfname = Configuration.mtlb_translated_file_name src_fname in
  write_companion_translated_source_file cfname src_fname
;;

let write_sime_translated_source_file =
  (fun fname src_fname ->
   let oc = Pervasives.open_out fname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     Mbd_to_target.print src_fname;
   Pervasives.close_out oc)
;;

let translate_sime_source_file src_fname =
  let cfname = Configuration.sime_translated_file_name src_fname in
  write_sime_translated_source_file cfname src_fname
;;

let compile src_fname =
  if Configuration.is_mdl_interface_source_file_name src_fname
    then compile_interface src_fname else
  if Configuration.is_mdl_implementation_source_file_name src_fname
    then compile_implementation src_fname else
  if Configuration.is_mdl_implementation_compiled_file_name src_fname
    then translate_implementation_compiled_file src_fname else

  if Configuration.is_mtlb_source_file_name src_fname
    then translate_mtlb_source_file src_fname else
  if Configuration.is_sime_source_file_name src_fname
    then translate_sime_source_file src_fname else

  if Configuration.is_matlab_source_file_name src_fname
    then translate_companion_source_file src_fname else

  Say.fatal_error
    (Printf.sprintf "do not know what to do with %S" src_fname)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
