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

(*let usage () = prerr_endline (get_usage ()); exit 1;;*)

let print_version () =
  let soft = Configuration.get_software_name ()
  and version = Configuration.get_interface_version () in
  Printf.eprintf "%s, version %s\n"
    soft version
;;

let print_interface_version () =
  Printf.eprintf "%s\n" (Configuration.get_interface_version ())
;;

let set_general_debug () =
  Configuration.set_debug ();
  Configuration.set_parsing_debug ();
;;

let parse_args () =
  Arg.parse [
    ("-I", Arg.String Path.push,
     "<directory-name>:\
    \n   add the directory name argument to the search path for files");
    ("-dparse", Arg.Unit Configuration.set_parsing_debug,
     ": trigger parsing debugging");
    ("-d", Arg.Unit Configuration.set_debug,
     ": trigger general debugging");
    ("-debug", Arg.Unit set_general_debug,
     ": trigger general debugging and parsing debugging");
    ("-c", Arg.String Configuration.set_source_file,
     ": compile only the source file argument");
    ("-o", Arg.String Configuration.set_target_file,
     ": compile to the target file argument");
    ("-tl", Arg.String Configuration.set_target_language,
     "<lang>: translate compiled file to <lang> source file\
    \n  (default <lang> is scicoslab)");
    ("-target-language", Arg.String Configuration.set_target_language,
     "<lang>: translate compiled file to <lang> source file\
    \n  (default <lang> is scicoslab)");
    ("-matlab-file", Arg.String Configuration.set_matlab_source_file,
     "<lang>: set the MatLab source file companion of a MDL file");
    ("-v", Arg.Unit Configuration.set_verbose,
     ": set the verbose mode");
    ("-no-warnings", Arg.Unit Configuration.set_no_warnings,
     ": set the no warnings mode");
    ("-version", Arg.Unit print_version,
     ": print the version of simport");
    ("-interface-version", Arg.Unit print_interface_version,
     ":\
   \n   print the version of model interfaces compatible with\
   \n   this version of simport");
  ]
  Configuration.set_source_file
  (get_usage ())
;;

let main do_file ppf =
  try
    Path.init (Configuration.get_init_path ());
    parse_args ();
    let fname = get_source_file () in
    do_file ppf fname
  with
  | Configuration.Error err ->
    Configuration.report_error Format.err_formatter err
;;


(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
