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

let treat_file ppf fname =
  let code = Mdl_to_code.read_mdl_file fname in
  Format.fprintf ppf "%a@."
    Code_to_scicoslab.print_translated_file code
;;

let do_compile = Main_gen.do_phase "compil" treat_file;;

let main ppf = Arguments.main do_compile ppf;;

main Format.std_formatter;;
