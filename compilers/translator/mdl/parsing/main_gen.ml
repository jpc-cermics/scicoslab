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

let do_phase phase treat_file ppf fname =
  if Configuration.get_verbose () then
    Format.fprintf Format.err_formatter "%s%,ing file %S@." phase fname;
  try treat_file ppf fname;
      if Configuration.get_verbose () then
        Format.fprintf Format.err_formatter
          "File %S successfully %s%,ed@." fname phase;
  with
  | Mdl_lexer.Error (e, pos_begin, pos_end) ->
    Format.fprintf Format.err_formatter
      "Lexical error: file %s, line %d, from char %d to char %d, %a@."
      pos_begin.Lexing.pos_fname
      pos_begin.Lexing.pos_lnum
      pos_begin.Lexing.pos_bol
      pos_end.Lexing.pos_cnum
      Mdl_lexer.report_error e
  | Mdl_parse_error.Error (loc, e) ->
    Format.fprintf Format.err_formatter
      "Parse error: file %s, line %d, from char %d to char %d, %a@."
      loc.Location.loc_start.Lexing.pos_fname
      loc.Location.loc_end.Lexing.pos_lnum
      loc.Location.loc_start.Lexing.pos_bol
      loc.Location.loc_end.Lexing.pos_cnum
      Mdl_parse_error.report_error e
  | Configuration.Error err ->
    Configuration.report_error Format.err_formatter err
;;

(*
 Local Variables:
  compile-command: "cd ..; make"
  End:
*)
