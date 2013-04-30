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

let treat_file _ppf fname =
  if Configuration.is_implementation_source_file_name fname then begin
    Mdl_compile.compile fname;
    Mdl_compile.translate_implementation_compiled_file
      (Configuration.implementation_compiled_file_name fname);
  end else
    Mdl_compile.compile fname;
;;

let do_compile = Main_gen.do_phase "compil" treat_file;;

let main ppf = Arguments.main do_compile ppf;;

main Format.std_formatter;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
