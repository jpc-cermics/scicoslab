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
    (fun _ppf -> Mdl_explicit_ast_print.print_explicit_mdl_file) sast
;;

let do_split = Main_gen.do_phase "splitt" treat_file;;

let main ppf = Arguments.main do_split ppf;;

main Format.std_formatter;;
