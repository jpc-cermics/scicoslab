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

(* $Id: main.ml 4947 2011-09-20 21:27:50Z weis $ *)

let treat_file ppf fname =
  let efname = Path.find fname in
  let get_token = Xml_to_tokens.read_file efname in
  let rec loop i =
    let token = get_token () in
    Format.fprintf ppf "token %d : %a@."
      i Xml_parser_print.print_token token;
    loop (i + 1) in
  try loop 1 with
  | End_of_file -> ()
;;

let do_lex = Main_gen.do_phase "lex" treat_file;;

let main ppf = Arguments.main do_lex ppf;;

main Format.std_formatter;;
