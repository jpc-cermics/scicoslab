(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2011 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

(** From MDL interface file to compiled interface file. *)

let write_interface_compiled_file, read_interface_compiled_file =
  (fun fname ast ->
   let oc = Path.open_out_bin fname in
   Marshal.to_channel oc ast [];
   Path.close_out oc),
  (fun fname ->
   let ic = Path.open_in_bin fname in
   let res = Marshal.from_channel ic in
   Path.close_in ic;
   res)
;;

let write_implementation_compiled_file, read_implementation_compiled_file =
  (fun fname ast ->
   let oc = Path.open_out_bin fname in
   Marshal.to_channel oc ast [];
   Path.close_out oc),
  (fun fname ->
   let ic = Path.open_in_bin fname in
   let res = Marshal.from_channel ic in
   Path.close_in ic;
   res)
;;

let compile_interface fname =
  let tbl = Mdl_to_explicit_ast.read_mdl_file fname in
  let cfname = Configuration.interface_compiled_file_name fname in
  write_interface_compiled_file cfname tbl
;;

let compile_implementation fname =
  let code = Mdl_to_code.read_mdl_file fname in
  let cfname = Configuration.implementation_compiled_file_name fname in
  write_implementation_compiled_file cfname code
;;

let write_translated_source_file =
  (fun fname code ->
   let oc = Path.open_out fname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     Code_to_target.print_translated_file code;
   Path.close_out oc)
;;

let translate_implementation_compiled_file fname =
  let code = read_implementation_compiled_file fname in
  let tname = Configuration.implementation_translated_file_name fname in
  write_translated_source_file tname code
;;

let write_matlab_translated_source_file =
  (fun fname src_fname ->
   let oc = Path.open_out fname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     M_to_target.print src_fname;
   Path.close_out oc)
;;

let translate_matlab_source_file src_fname =
  let cfname = Configuration.matlab_translated_file_name src_fname in
  write_matlab_translated_source_file cfname src_fname
;;

let translate_octave_source_file src_fname =
  let cfname = Configuration.octave_translated_file_name src_fname in
  write_matlab_translated_source_file cfname src_fname
;;

let write_simulink_expression_translated_source_file =
  (fun fname src_fname ->
   let oc = Path.open_out fname in
   let ppf = Format.formatter_of_out_channel oc in
   Format.fprintf ppf "%a@."
     Mbd_to_target.print src_fname;
   Path.close_out oc)
;;

let translate_simulink_expression_source_file src_fname =
  let cfname = Configuration.simulink_expression_translated_file_name src_fname in
  write_simulink_expression_translated_source_file cfname src_fname
;;

let compile fname =
  if Configuration.is_interface_source_file_name fname
  then compile_interface fname else
  if Configuration.is_implementation_source_file_name fname
  then compile_implementation fname else
  if Configuration.is_implementation_compiled_file_name fname
  then translate_implementation_compiled_file fname else
  if Configuration.is_matlab_source_file_name fname
  then translate_matlab_source_file fname else
  if Configuration.is_octave_source_file_name fname
  then translate_octave_source_file fname else
  if Configuration.is_simulink_expression_source_file_name fname
  then translate_simulink_expression_source_file fname else
  Say.fatal_error
    (Printf.sprintf "do not know what to do with %S" fname)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
