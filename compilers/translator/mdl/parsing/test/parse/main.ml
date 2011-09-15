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
  let ast = Mdl_to_ast.read_mdl_file fname in
  Format.fprintf ppf "%a@."
    (fun _ppf -> Mdl_ast_print.print_mdl_file) ast
;;

let do_parse = Main_gen.do_phase "pars" treat_file;;

let main ppf = Arguments.main do_parse ppf;;

main Format.std_formatter;;
