(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2013-2013 INRIA                                          *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: xml_parser_error.mli 6062 2013-09-29 20:02:17Z weis $ *)

type error =
   | Invalid_xml_name of string
   | Invalid_closing_tag of Xml_basics_ast.tag_name * Xml_basics_ast.tag_name
(** The various errors when parsing. *)
;;

exception Error of error * Lexing.position * Lexing.position;;

(** {6 Explaining parsing errors} *)

let report_error ppf = function
  | Invalid_xml_name s ->
     Format.fprintf ppf "Invalid XML name %S." s
  | Invalid_closing_tag (btag, etag) ->
    Format.fprintf ppf
      "Invalid markup: opening (%S) and closing (%S) tag names do not match."
      (Xml_basics_ast.of_xml_name btag)
      (Xml_basics_ast.of_xml_name etag)
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
