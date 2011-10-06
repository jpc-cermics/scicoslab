(***********************************************************************)
(*                                                                     *)
(*                        SciCos compiler                              *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id$ *)

open Configuration;;

let get_usage () =
  let soft = Configuration.get_software_name () in
  Printf.sprintf
    "Usage: %s [options] <filename>\
    \n  options are:"
    soft
;;

let usage () = prerr_endline (get_usage ()); exit 1;;

let print_version () =
  let soft = Configuration.get_software_name ()
  and version = Configuration.get_interface_version () in
  Printf.eprintf "%s, version %s\n"
    soft version
;;

let print_interface_version () =
  Printf.eprintf "%s\n" (Configuration.get_interface_version ())
;;

let parse_args () =
  Arg.parse [
    ("-I", Arg.String Path.push,
     "<directory-name>:\
   \n   add the directory name argument to the search path for files");
    ("-dparse", Arg.Unit Configuration.set_parsing_debug,
     ": trigger parsing debugging");
    ("-d", Arg.Unit Configuration.set_parsing_debug,
     ": trigger general debugging");
    ("-v", Arg.Unit Configuration.set_verbose,
     ": set the verbose mode");
    ("-version", Arg.Unit print_version,
     ": print the version of simport");
    ("-interface-version", Arg.Unit print_interface_version,
     ":\
   \n   print the version of model interfaces compatible with \
        this version of simport");
  ]
  Configuration.add_implementation_source_file
  (get_usage ())
;;

let main do_file ppf =
  Path.init (Configuration.get_init_path ());
  parse_args ();
  let fnames = get_implementation_source_files () in
  List.iter (do_file ppf) fnames
;;
