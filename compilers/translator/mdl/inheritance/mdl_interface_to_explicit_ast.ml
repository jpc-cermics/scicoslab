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
   We treat here our interface semantics for Simulink files, in particular the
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

let check_interface iname intf =
  if iname <> intf.ei_name then
    explicit_error (Printf.sprintf
      "enter_explicit_interface: interface in %s has name %s, \
       wich should be %s"
      intf.ei_source
      intf.ei_name
      iname) else
    check_interface_version intf
;;

let read_simulink_interface_file explicit_fname =
  let dast = Mdl_to_deep_ast.read_mdl_file explicit_fname in
  match dast with
  | Deep_interface dint -> dint
  | Deep_implementation _ds ->
    Mdl_basics_to_explicit_ast.explicit_error
      (Printf.sprintf "%s is not a valid Simulink interface file"
         (Path.of_explicit_file_name explicit_fname))
;;

let enter_simulink_interface dintf =
  match dintf with
  | {
      deep_interface_name = iname;
      deep_interface_explicit_file_name = efname;
      deep_block_interfaces = dis;
    } ->
  (* let iname = Configuration.simulink_interface_name efname in *)
  (* let explicit_fname = Path.find efname in *)
  let dintf = create_explicit_interface iname efname in
  let eibt_tbl = dintf.ei_table in
  enter_explicit_block_interface eibt_tbl dis;
  dintf
;;

let read_simulink_interface_source_file explicit_fname =
  Say.debug (Printf.sprintf
    "read_interface_source_file %s"
    (Path.of_explicit_file_name explicit_fname));
  let dintf = read_simulink_interface_file explicit_fname in
  enter_simulink_interface dintf
;;

(** From Simulink interface file to compiled interface file. *)

let read_simulink_interface_marshaled_file, write_simulink_interface_marshaled_file =
  Umarshal.read_write_file ()
;;

let save_marshaled_interface explicit_file_name intf =
  let explicit_cfname =
    Configuration.simulink_interface_marshaled_file_name explicit_file_name in
  write_simulink_interface_marshaled_file explicit_cfname intf
;;

let load_marshaled_interface_file explicit_fname =
  let intf = read_simulink_interface_marshaled_file explicit_fname in
  check_interface_version intf;
  intf
;;

let load_simulink_interface_source_file explicit_file_name =
  Say.debug (Printf.sprintf
    "load_simulink_interface_source_file %s"
    (Path.of_explicit_file_name explicit_file_name));
  read_simulink_interface_source_file explicit_file_name
;;

  (* check_interface iname intf; *)
let load_simulink_interface iname =
  Say.debug (Printf.sprintf "load_simulink_interface %s" iname);
  let cfname =
    Path.add_extension
      iname Configuration.simulink_interface_marshaled_file_extension in
  if Path.exists cfname then
    let explicit_cfname = Path.find cfname in
    let intf = load_marshaled_interface_file explicit_cfname in
    check_interface iname intf;
    intf else
  let fname =
    Path.add_extension
      iname Configuration.simulink_interface_source_file_extension in
  if Path.exists fname then
    let explicit_file_name = Path.find fname in
    let intf = load_simulink_interface_source_file explicit_file_name in
    check_interface iname intf;
    save_marshaled_interface explicit_file_name intf;
    intf
  else
    explicit_error
      (Printf.sprintf
         "load_simulink_interface: interface %s was not found." iname)
;;

let load_simulink_interfaces () =
  let interface_names = Configuration.get_interface_names () in
  List.map load_simulink_interface interface_names
;;

let interface_to_explicit_ast dintf =
  let eintf = enter_simulink_interface dintf in
  Mdl_explicit_ast.Explicit_interface eintf
;;
(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
