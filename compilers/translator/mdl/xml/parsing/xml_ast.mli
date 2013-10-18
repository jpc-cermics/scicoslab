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

(* $Id: xml_ast.mli 6062 2013-09-29 20:02:17Z weis $ *)

(* The definition of Abstraxt Syntax Trees for XML documents. *)

type document =
  | Xml_document of document_content

and document_content =
  {
    prolog : prolog;
    element : element;
    misc_star : misc_star;
  }

and prolog =
  | XML_prolog of prolog_content

and prolog_content =
  {
    xml_decl : xml_decl option;
    xml_misc_star : misc_star;
    xml_doc_type_decl : doc_type_decl option;
  }

and element = string (* FIXME *)

and xml_decl =
  | Xml_decl of xml_decl_content

and xml_decl_content =
  {
    version_info : string;
    encoding_decl : string option;
    sd_decl : sd_decl option;
    space_opt : string option;
  }

and sd_decl = string (* FIXME *)

and misc_star = misc list
and misc = string (* FIXME *)

and doc_type_decl =
  {
    doctype_name : string option;
    int_subset : string option;
  }
;;

type regexp =
  | Regexp_empty
  | Regexp_any
  | Regexp_name of string
  | Regexp_children
  | Regexp_mixed
  | Regexp_choice of regexp * regexp
  | Regexp_seq of regexp * regexp list

  | Regexp_opt of regexp
  | Regexp_star of regexp
  | Regexp_plus of regexp
;;

(*

 Local Variables:
  compile-command: "cd ..; make"
  End:

*)
