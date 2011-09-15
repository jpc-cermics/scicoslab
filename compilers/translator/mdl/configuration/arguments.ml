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
    \n  options are:\
    \n    -I <directory-name>:\
    \n       add the directory name argument to the search path for files\
    \n    -d: trigger debugging\
    \n    -dparse: trigger parser debugging\
    \n    -v: set verbose mode\
    \n    -version: print the version of the running software\
    \n    -interface-version: print the version of compiled interfaces\
    \n       compatible with this version of %s\
    "
    soft soft
;;

let usage () = prerr_endline (get_usage ()); exit 1;;

let print_version () =
  Printf.eprintf "%s, version %s\n"
    (Configuration.get_software_name ())
    (Configuration.get_software_version ())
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
     ":\
    \n   trigger parser debugging");
    ("-d", Arg.Unit Configuration.set_parsing_debug,
     ":\
    \n   trigger debugging");
    ("-v", Arg.Unit Configuration.set_verbose,
     ":\
    \n   set verbose mode");
    ("-version", Arg.Unit print_version,
     ":\
    \n   print the version of the running software");
    ("-interface-version", Arg.Unit print_interface_version,
     ":\
    \n   print the version of interfaces compatible with the running software");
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
