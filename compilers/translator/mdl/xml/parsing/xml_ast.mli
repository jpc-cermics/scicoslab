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
  | Xml_prolog of prolog_content

and prolog_content =
  {
    xml_decl : xml_decl option;
    xml_misc_star : misc_star;
    xml_doc_type_decl : doc_type_decl option;
  }

and element =
  | Xml_element of element_content
and element_content = {
  tag : tag;
  children : tag_childs;
}

and tag =
  | Xml_tag of tag_content
and tag_content = {
  name : string;
  attributes : attributes;
}
and attributes = attribute list
and attribute = {
  attribute_name : string;
  attribute_value : string;
}

and tag_childs = tag_child list
and tag_child =
  | Child_char_data of string
  | Child_element of element
  (* we lex the refgerences in CharData *)
  (* | Child_reference of reference *)
  | Child_cdsect of string
  | Child_pi of pi

and reference = string (* FIXME *)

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
and misc =
  | Misc_comment of string
  | Misc_pi of pi
  | Misc_space of string

and pi = (string * string)

and doc_type_decl =
  | Doc_type_decl of doc_type_decl_content
and doc_type_decl_content =
  {
    doctype_name : string;
    external_id : external_id option;
    int_subset : int_subset option;
  }

and external_id =
  | System of string
  | Public of string * string

and int_subset = int_subset_elem list
and int_subset_elem =
  | Markup_decl of markup_decl
  | Decl_sep of string (* FIXME *)

and element_decl = (string * regexp)
and markup_decl =
  | Element_decl of element_decl
  | Att_list_decl of string
  | Entity_decl of string
  | Notation_decl of string
  | Pi_decl of pi
  | Comment_decl of string
and regexp =
  | Regexp_empty
  | Regexp_any
  | Regexp_name of string
  | Regexp_children of children
  | Regexp_mixed of mixed
  | Regexp_mod of regexp_mod * regexp

and mixed =
  | PCData
  | PCData_alternatives of string list
  | PCData_alternatives_PEReferences of string list

and regexp_mod =
  | Opt_mod
  | Star_mod
  | Plus_mod
and children =
  | Regexp_choice of regexp_mod option * regexp * regexp * regexp list
  | Regexp_seq of regexp_mod option * regexp * regexp list
;;

(*

 Local Variables:
  compile-command: "cd .; ./make"
  End:

*)
