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
  let sast = Mdl_to_split_ast.read_mdl_file fname in
  Format.fprintf ppf "%a@."
    Mdl_explicit_ast_print.print_explicit_mdl_file sast
;;

let do_split = Main_gen.do_phase "split" treat_file;;

let main = Arguments.main do_split;;

main Format.std_formatter;;
