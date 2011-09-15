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
  let get_token = Mdl_to_tokens.read_mdl_file fname in
  let rec loop i =
    let lexem = get_token () in
    Format.fprintf ppf "lexem %d : %a@."
      i Mdl_lex_print.print_lexem lexem;
    loop (i + 1) in
  try loop 1 with
  | End_of_file -> ()
;;

let do_lex = Main_gen.do_phase "lex" treat_file;;

let main ppf = Arguments.main do_lex ppf;;

main Format.std_formatter;;
