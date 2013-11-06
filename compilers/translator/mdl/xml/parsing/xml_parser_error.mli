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

val report_error : Format.formatter -> error -> unit;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
