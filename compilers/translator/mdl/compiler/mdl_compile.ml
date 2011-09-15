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

(** From MDL file to compiled file. *)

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

let compile_interface fname =
  let tbl = Mdl_to_explicit_ast.read_mdl_file fname in
  let cfname = Configuration.interface_compiled_file_name fname in
  write_interface_compiled_file cfname tbl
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

let compile_implementation fname =
  let code = Mdl_to_code.read_mdl_file fname in
  let cfname = Configuration.implementation_compiled_file_name fname in
  write_implementation_compiled_file cfname code
;;

let compile fname =
  if Configuration.is_interface_source_file_name fname
  then compile_interface fname
  else compile_implementation fname
;;
