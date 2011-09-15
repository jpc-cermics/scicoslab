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

let treat_file ppf fname =
  let code = Mdl_to_code.read_mdl_file fname in
  Format.fprintf ppf "%a@."
    Code_to_scicoslab.print_translated_file code
;;

let do_translate = Main_gen.do_phase "translat" treat_file;;

let main ppf = Arguments.main do_translate ppf;;

main Format.std_formatter;;
