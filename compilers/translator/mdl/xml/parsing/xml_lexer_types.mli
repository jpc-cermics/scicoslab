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

(* $Id: xml_lexer_types.mli 6062 2013-09-29 20:02:17Z weis $ *)

type start_document =
  | Start_prolog
  | Start_element
;;

type att = Xml_basics_ast.tag_attribute_name * Xml_basics_ast.att_value;;

type token_tag = Xml_basics_ast.tag_name * attributes
and attributes = att list
;;

(*
type reference =
  | Reference of Xml_basics_ast.reference
;;
type char_data =
  | Char_data of Xml_basics_ast.text
;;
*)

type char_data_intercal =
  (Xml_basics_ast.char_data_text, Xml_basics_ast.reference) Intercal.t
;;

(*
 Local Variables:
  compile-command: "cd ../..; make"
 End:
*)
