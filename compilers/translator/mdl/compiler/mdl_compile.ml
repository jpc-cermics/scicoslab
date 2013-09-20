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

let read_mdl_implementation_marshaled_file,
    write_mdl_implementation_marshaled_file =
  Umarshal.read_write_file ()
;;

(** From MDL interface file to compiled interface file. *)
let compile_mdl_interface fname =
  let intf =
    Mdl_interface_to_explicit_ast.load_mdl_interface_source_file fname in
  let cfname = Configuration.mdl_interface_marshaled_file_name fname in
  Mdl_interface_to_explicit_ast.write_mdl_interface_marshaled_file cfname intf
;;

(** From MDL implementation file to compiled implementation file. *)
let write_translated_source_file =
  (fun fname code ->
   let oc = Pervasives.open_out fname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     Code_to_target.print_translated_file code;
   Pervasives.close_out oc)
;;

let translate_mdl_implementation_marshaled_file fname =
  let code = read_mdl_implementation_marshaled_file fname in
  let tname = Configuration.mdl_implementation_translated_file_name fname in
  write_translated_source_file tname code
;;

let compile_mdl_implementation fname =
  let code = Mdl_to_code.read_mdl_file fname in
  let cfname = Configuration.mdl_implementation_marshaled_file_name
    (Path.of_explicit_file_name fname) in
  write_mdl_implementation_marshaled_file cfname code;
  translate_mdl_implementation_marshaled_file cfname
;;

let write_companion_translated_source_file =
  (fun efname src_fname ->
   let oc = Path.open_out efname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     M_to_target.print src_fname;
   Pervasives.close_out oc)
;;

let translate_companion_source_file explicit_src_fname =
  let cfname = Configuration.get_companion_target_file () in
  let ecfname = Path.find cfname in
  write_companion_translated_source_file ecfname explicit_src_fname
;;

let translate_mtlb_source_file src_fname =
  (* let explicit_src_fname = Path.find src_fname in *)
  let cfname = Configuration.mtlb_translated_file_name src_fname in
  let ecfname = Path.find cfname in
  write_companion_translated_source_file ecfname src_fname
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
  write_sime_translated_source_file cfname (Path.find src_fname)
;;

let compile explicit_src_fname =
  let src_fname = Path.of_explicit_file_name explicit_src_fname in
  if Configuration.is_mdl_interface_source_file_name src_fname
    then compile_mdl_interface src_fname else
  if Configuration.is_mdl_implementation_source_file_name src_fname
    then compile_mdl_implementation (Path.find src_fname) else
  if Configuration.is_mdl_implementation_marshaled_file_name src_fname
    then translate_mdl_implementation_marshaled_file src_fname else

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
