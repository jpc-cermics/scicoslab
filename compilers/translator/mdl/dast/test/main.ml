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
  let dast = Mdl_to_deep_ast.read_mdl_file fname in
  Format.fprintf ppf "%a@."
    (fun _ppf -> Mdl_deep_ast_print.print_deep_mdl_file) dast
;;

let do_dast = Main_gen.do_phase "dast" treat_file;;

let main ppf = Arguments.main do_dast ppf;;

main Format.std_formatter;;
