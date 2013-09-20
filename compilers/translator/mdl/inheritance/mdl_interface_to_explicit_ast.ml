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

(* From deep syntax to completely explicit inherited tree:
   We treat here our interface semantics for MDL files, in particular the
   predefined pervasives list of blocks, as defined in file "pervasives.mdli".
*)

open Mdl_deep_ast;;
open Mdl_basics_to_explicit_ast;;
open Mdl_basics_explicit_ast;;
open Mdl_interface_explicit_ast;;

(* The function enters the list of blocks found in an interface block
   specification file, in the explicit_interface_table association table
   argument.
*)

let make_ebip_tbl block_parameters =
  let (ebip_tbl : explicit_block_interface_parameters_table) =
    Hashtbl.create (Configuration.get_mean_block_parameters ()) in
  let enter_parameter { Binding.bound_ident = id; bound_value = v; } =
    (* FIXME: should verify parameter uniqueness. *)
    Hashtbl.add ebip_tbl id v in
  List.iter enter_parameter block_parameters;
  ebip_tbl
;;

let enter_explicit_interface_block eibt_tbl ebt ebi =
  if not (Hashtbl.mem eibt_tbl ebt) then Hashtbl.add eibt_tbl ebt ebi else
  begin
    Hashtbl.replace eibt_tbl ebt ebi;
    if Configuration.get_debug () then
      let sebt = string_of_explicit_block_type ebt in
      let fname = Configuration.get_source_file () in
      Say.warning
        (Printf.sprintf
           "block type %s occurs multiple times in interface %s" sebt fname);
  end
;;

let enter_deep_interface_block eibt_tbl = function
  | Deep_block_interface_simulink {
      deep_block_interface_type = block_type;
      deep_block_interface_source_block = block_source_block;
      deep_block_interface_ports_description = ports_desc;
      deep_block_interface_parameters = block_parameters;
    } ->
    let ebt = Explicit_block_type block_type in
    let ebip_tbl = make_ebip_tbl block_parameters in
    let ebi = {
      ebi_source_block = block_source_block;
      ebi_ports_description = ports_desc;
      ebi_kind = Ebik_primitive;
      ebi_parameters = ebip_tbl;
    } in
    enter_explicit_interface_block eibt_tbl ebt ebi
  | Deep_block_interface_subsystem {
      deep_block_interface_type = block_source_type;
      deep_block_interface_source_block = block_source_block;
      deep_block_interface_ports_description = ports_desc;
      deep_block_interface_parameters = block_parameters;
    } ->
    let ebt = Explicit_block_source_type block_source_type in
    let ebip_tbl = make_ebip_tbl block_parameters in
    let ebi = {
      ebi_source_block = block_source_block;
      ebi_ports_description = ports_desc;
      ebi_kind = Ebik_subsystem;
      ebi_parameters = ebip_tbl;
    } in
    enter_explicit_interface_block eibt_tbl ebt ebi
  | Deep_block_interface_s_function  {
      deep_block_interface_type = block_source_type;
      deep_block_interface_source_block = block_source_block;
      deep_block_interface_ports_description = ports_desc;
      deep_block_interface_parameters = block_parameters;
    } ->
    let ebt = Explicit_block_source_type block_source_type in
    let ebip_tbl = make_ebip_tbl block_parameters in
    let ebi = {
      ebi_source_block = block_source_block;
      ebi_ports_description = ports_desc;
      ebi_kind = Ebik_s_function;
      ebi_parameters = ebip_tbl;
    } in
    enter_explicit_interface_block eibt_tbl ebt ebi
;;

let enter_explicit_block_interface eibt_tbl dbis =
  List.iter (enter_deep_interface_block eibt_tbl) dbis
;;

let create_explicit_block_interface_table () =
  let max_block_types = Configuration.get_max_block_types () in
  Hashtbl.create max_block_types
;;

let create_explicit_interface iname explicit_fname =
  {
    ei_version = Configuration.get_interface_version ();
    ei_name = iname;
    ei_source = Path.of_explicit_file_name explicit_fname;
    ei_table = create_explicit_block_interface_table ();
  }
;;

let check_interface_version intf =
  let v = intf.ei_version in
  if not (v = Configuration.get_interface_version ()) then
  explicit_error (
    Printf.sprintf
      "enter_explicit_interface: interface in %s has version %s, \
       which is not compatible with the current %s interface version (%s)"
      intf.ei_source v
      (Configuration.get_software_name ())
      (Configuration.get_interface_version ()))
;;

let read_mdl_interface_file explicit_fname =
  let dast = Mdl_to_deep_ast.read_mdl_file explicit_fname in
  match dast with
  | Deep_interface dint -> dint
  | Deep_implementation _ds ->
    Mdl_basics_to_explicit_ast.explicit_error
      (Printf.sprintf "%s is not a valid MDL interface file"
	 (Path.of_explicit_file_name explicit_fname))
;;

let enter_mdl_interface explicit_fname (Deep_block_interfaces dis) =
  let iname = Configuration.mdl_interface_name
    (Path.of_explicit_file_name explicit_fname) in
  let intf = create_explicit_interface iname explicit_fname in
  let eibt_tbl = intf.ei_table in
  enter_explicit_block_interface eibt_tbl dis;
  intf
;;

let read_mdl_interface_source_file explicit_fname =
  Say.debug (Printf.sprintf
    "read_interface_source_file %s"
    (Path.of_explicit_file_name explicit_fname));
  let dint = read_mdl_interface_file explicit_fname in
  enter_mdl_interface explicit_fname dint
;;

(** From MDL interface file to compiled interface file. *)

let read_mdl_interface_marshaled_file, write_mdl_interface_marshaled_file =
  Umarshal.read_write_file ()
;;

let save_marshaled_interface fname intf =
  let cfname = Configuration.mdl_interface_marshaled_file_name fname in
  let explicit_cfame = Path.find cfname in
  write_mdl_interface_marshaled_file
    (Path.of_explicit_file_name explicit_cfame)
    intf
;;

let load_marshaled_interface_file fname =
  Say.debug (Printf.sprintf "load_marshaled_interface_file %s" fname);
  let explicit_fname =
    try Path.find fname with
    | Sys_error s ->
      explicit_error (Printf.sprintf
        "load_marshaled_interface_file: file %s was not found (%s)"
	fname
	s) in
  Say.debug (Printf.sprintf "read_mdl_interface_marshaled_file %s" fname);
  (* read/write marshalled file don't use explicit_file_name because we assume
     it's too low level for such an abtsraction *)
  let intf = read_mdl_interface_marshaled_file
    (Path.of_explicit_file_name explicit_fname) in
  check_interface_version intf;
  intf
;;

let load_mdl_interface_source_file fname =
  Say.debug (Printf.sprintf "load_mdl_interface_source_file %s" fname);
  let explicit_fname =
    try Path.find fname with
    | Sys_error s ->
      explicit_error (Printf.sprintf
        "load_mdl_interface_source_file: file %s was not found (%s)"
	fname
	s) in
  let intf = read_mdl_interface_source_file explicit_fname in
  check_interface_version intf;
  intf
;;

let load_mdl_interface iname =
  Say.debug (Printf.sprintf "load_mdl_interface %s" iname);
  let cfname =
    Path.add_suffix iname Configuration.mdl_interface_marshaled_file_suffix in
  if Path.exists cfname then load_marshaled_interface_file cfname else
  let fname =
    Path.add_suffix iname Configuration.mdl_interface_source_file_suffix in
  if Path.exists fname then
    let intf = load_mdl_interface_source_file fname in
    save_marshaled_interface fname intf;
    intf
  else
    explicit_error
      (Printf.sprintf
         "load_mdl_interface: interface %s was not found." iname)
;;

let load_mdl_interfaces () =
  let interface_names = Configuration.get_interface_names () in
  List.map load_mdl_interface interface_names
;;

let interface_to_explicit_ast (Deep_block_interfaces _dis as dint) =
  let fname = Configuration.get_source_file () in
  let explicit_fname = Path.find fname in
  let intf = enter_mdl_interface explicit_fname dint in
  Mdl_explicit_ast.Explicit_interface intf
;;
(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
