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

(* $Id: main_gen.ml 5890 2013-09-10 00:20:33Z weis $ *)

let do_phase phase treat_file ppf fname =
  if Configuration.get_verbose () then
    Format.fprintf Format.err_formatter "%s%,ing file %S@." phase fname;
  try treat_file ppf fname;
      if Configuration.get_verbose () then
        Format.fprintf Format.err_formatter
          "File %S successfully %s%,ed@." fname phase;
  with
  | Xml_lexer.Error (e, pos_begin, pos_end) ->
    Format.fprintf Format.err_formatter
      "Lexical error: file %s, line %d, from char %d to char %d, %a@."
      pos_begin.Lexing.pos_fname
      pos_begin.Lexing.pos_lnum
      pos_begin.Lexing.pos_bol
      pos_end.Lexing.pos_cnum
      Xml_lexer.report_error e
(*
  | Xml_parse_error.Error (loc, e) ->
    Format.fprintf Format.err_formatter
      "Parse error: file %s, line %d, from char %d to char %d, %a@."
      loc.Location.loc_start.Lexing.pos_fname
      loc.Location.loc_end.Lexing.pos_lnum
      loc.Location.loc_start.Lexing.pos_bol
      loc.Location.loc_end.Lexing.pos_cnum
      Xml_parse_error.report_error e
*)
  | Configuration.Error err ->
    Configuration.report_error Format.err_formatter err
(*
  | Mtlb_lexer.Error (e, pos_begin, pos_end) ->
    let loc = Mtlb_location.mk_loc pos_begin pos_end in
    Format.fprintf Format.err_formatter
      "Lexical error: %a@.%a@."
      Mtlb_location.print loc
      Mtlb_lexer.report_error e
  | Mtlb_syntaxerr.Error (Mtlb_syntaxerr.Other loc) ->
    Format.fprintf Format.err_formatter
      "Syntax error: %a@."
      Mtlb_location.print loc
      (* Mtlb_syntaxerr.report_error (Mtlb_syntaxerr.Other loc) *)
*)
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
