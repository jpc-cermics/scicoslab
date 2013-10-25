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

type xml_name = string;;
type space = string;;
type att_value = string;;
type char_data_text = string;;
type comment = string;;
type instrs = string;;
type system_literal = string;;
type pubid_literal = string;;
type cdata = string;;
type version_number = string;;
type encoding_name = string;;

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
  | Empty_element_tag of tag
  | Content_element_tag of tag * element_content

and tag =
  {
    tag_name : xml_name;
    tag_attributes : tag_attribute list;
  }
and tag_attribute =
  {
    tag_attribute_name : xml_name;
    tag_attribute_value : att_value;
  }

and char_data =
  | Char_data of char_data_text

and element_content =
  | Element_content of char_data option * (tag_child * char_data option) list

and tag_child =
  | Child_element of element
  | Child_cd_sect of cdata
  | Child_pi of pi
  | Child_comment of comment
  | Child_reference of xml_name

and xml_decl =
  | Xml_decl of xml_decl_content

and xml_decl_content =
  {
    version_info : version_number;
    encoding_decl : encoding_name option;
    sd_decl : sd_decl option;
  }

and sd_decl = bool

and misc_star = misc list
and misc =
  | Misc_comment of comment
  | Misc_pi of pi
  | Misc_space of space

and pi =
  {
    pi_target : xml_name;
    pi_instrs : instrs;
  }

and doc_type_decl =
  | Doc_type_decl of doc_type_decl_content
and doc_type_decl_content =
  {
    doctype_name : xml_name;
    external_id : external_id option;
    int_subset : int_subset option;
  }

and external_id =
  | System of system_literal
  | Public of pubid_literal * system_literal

and public_id = pubid_literal

and int_subset = int_subset_elem list
and int_subset_elem =
  | Markup_decl of markup_decl
  | Decl_pe_reference of xml_name
  | Decl_space of space

and notation_id =
  | External_id of external_id
  | Public_id of public_id
and entity_decl = string (* FIXME *)
and markup_decl =
  | Element_decl of (xml_name * regexp)
  | Att_list_decl of xml_name
  | Entity_decl of entity_decl
  | Notation_decl of (xml_name * notation_id)
  | Pi_decl of pi
  | Comment_decl of comment
and regexp =
  | Regexp_empty
  | Regexp_any
  | Regexp_name of xml_name
  | Regexp_children of children
  | Regexp_mixed of mixed
  | Regexp_mod of regexp_mod * regexp

and mixed =
  | PCData
  | PCData_empty
  | PCData_alternatives of xml_name list
  | PCData_alternatives_PEReferences of xml_name list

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
