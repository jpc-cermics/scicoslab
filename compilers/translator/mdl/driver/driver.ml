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

let treat_file _ppf src_fname =
  let src_fname = Path.find src_fname in
  if Configuration.is_mdl_implementation_source_file_name src_fname then begin
    Mdl_compile.compile src_fname;
    Mdl_compile.translate_implementation_compiled_file
      (Configuration.mdl_implementation_compiled_file_name src_fname);
  end else
    Mdl_compile.compile src_fname;
;;

let do_compile = Main_gen.do_phase "compil" treat_file;;

let main ppf = Arguments.main do_compile ppf;;

main Format.std_formatter;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
