%{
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

(* $Id: xml_parser.mly 6062 2013-09-29 20:02:17Z weis $ *)

(* Prelude part: this is pure Caml. *)

(* The parser *)

open Xml_ast;;

let make_regexp_mod mod_opt regexp =
  match mod_opt with
  | None -> regexp
  | Some mmod -> Regexp_mod (mmod, regexp)
;;

let make_regexp_choice mod_opt = function
  | x :: y :: xs -> Regexp_choice (mod_opt, x, y, xs)
  | _ -> assert false
;;

let make_regexp_seq mod_opt = function
  | x :: xs -> Regexp_seq (mod_opt, x, xs)
  | _ -> assert false
;;

(* Should verify 1. [0-9]+ *)
let make_version s = s;;

let make_enc_name s = s;;

let not_implemented s =
  failwith (Format.sprintf "Xml_parser.%s not implemented" s)
;;

let make_pubid_literal _ =
  not_implemented "make_pubid_literal"
;;

let make_empty_element tag =
  Xml_element {
    tag = Xml_tag tag;
    children = [];
  }
;;

let make_content_elem_tag tag_content children etag =
  if tag_content.name <> etag then
    not_implemented "make_content_elem_tag not corresponding ETag error"
  else
    Xml_element {
      tag = Xml_tag tag_content;
      children = children;
    }
;;

let make_attribute x y =
  Xml_attribute {
    attribute_name = x;
    attribute_value = y;
  }
;;

let make_att_value_literal s =
  s
;;

let check_is_empty_CharData s =
  let ls = String.length s in
  let rec loop i =
    if i >= ls then true else
      let c = s.[i] in
      (c = ' ' || c = '\t' || c = '\r' || c = '\n') &&
        loop (succ i) in
  if not (loop 0) then
    not_implemented "check_is_empty_CharData error case"
;;

let trace s x =
  Format.eprintf "%s@." s;
  x
;;

%}

%token Eof
%token OpenBracket
%token CloseBracket
%token OpenParen
%token CloseParen
%token CloseParenStar

%token Question
%token Star
%token Plus
%token Slash
%token Eq
%token Comma
%token Bar

%token XmlDeclStart
%token XmlDeclEnd

%token NameSystem
%token NamePublic
%token NameEmpty
%token NameAny
%token PCDATA

%token Version
%token Encoding
%token Standalone

%token <string> Space
%token <string> Comment

%token <string> SystemLiteral
%token <string> PEReference

%token <string> CData
%token <string> CharData

%token <string * (string * string) list> STag
%token <string * (string * string) list> EmptyElemTag

%token <string> STagStart
%token <string> ETag

%token <string> Name
%token <string> AltName
%token <string> DocTypeName
%token <string> ElementName

%token <string * string> PI

%start document
%type <Xml_ast.document> document

%%
document :
 | prolog element misc_star
   {
     Xml_document {
       prolog = $1;
       element = $2;
       misc_star = $3;
     }
   }
 | prolog element misc_star CharData
   {
     check_is_empty_CharData $4;
     Xml_document {
       prolog = $1;
       element = $2;
       misc_star = $3;
     }
   }
;

/* [28] doctypedecl ::=
  '<!DOCTYPE' S Name (S ExternalID)? S? ('[' intSubset ']' S?)? '>' */

/* Document/Prolog */
prolog : xml_decl_opt misc_star doc_type_decl_opt
  {
    let misc_star, xml_doc_type_decl =
      match $3 with
      | None -> $2, None
      | Some (x, ys) -> List.rev_append (List.rev $2) ys, Some x in
    let prolog = Xml_prolog {
      xml_decl = $1;
      xml_misc_star = misc_star;
      xml_doc_type_decl = xml_doc_type_decl;
    } in
    let s = Format.asprintf "%a@." Xml_ast_print.print_prolog prolog in
    trace s prolog
  }
;

/* Document/Prolog/xmldecl_opt */
xml_decl_opt :
  | { None }
  | xml_decl { trace "xml_decl_opt some" (Some $1) }
;

xml_decl : XmlDeclStart version_info encoding_decl_opt sd_decl_opt space_opt XmlDeclEnd
  { trace "TEST2"
      (Xml_decl
         {
           version_info = $2;
           encoding_decl = $3;
           sd_decl = $4;
           space_opt = $5;
         })
  }
;

version_info :
  | Version Eq SystemLiteral { make_version $3 }
;


encoding_decl_opt :
  | { None }
  | encoding_decl { Some $1 }

/* [80] EncodingDecl ::= S 'encoding' Eq ('"' EncName '"' | "'" EncName "'" ) */
encoding_decl :
  | Encoding Eq SystemLiteral
    { make_enc_name $3 }
;

sd_decl_opt :
  | { None }
  | sdd_decl { Some $1 }
;

sdd_decl :
  | { "FIXME" }
;

space_opt :
  | { None }
  | Space { Some $1 }
;

/* Document/Prolog/doc_type_decl_opt */
doc_type_decl_opt :
  | { None }
  | doc_type_decl misc_star { Some ($1, $2) }
;

doc_type_decl :
  DocTypeName externalid_opt int_subset_outer_opt
  {
    Doc_type_decl {
      doctype_name = $1;
      external_id = $2;
      int_subset = $3;
    }
  }
;

externalid_opt :
  | { None }
  | externalid { Some $1 }
;
externalid :
  | NameSystem SystemLiteral { System $2 }
  | NamePublic pubid_literal SystemLiteral { Public ($2, $3) }
;

/* Document/Prolog/doc_type_decl_opt/int_subset_outer_opt */
int_subset_outer_opt :
  | { None }
  | int_subset_outer { Some $1 }
;

int_subset_outer :
  OpenBracket int_subset CloseBracket { $2 }
;

int_subset :
  | { [] }
  | Space int_subset { $2 }
  | int_subset_elem int_subset { $1 :: $2 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem */
int_subset_elem :
  | markup_decl { Markup_decl $1 }
  | decl_sep { Decl_sep $1 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/decl_sep */
decl_sep :
  PEReference { $1 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/markup_decl */
markup_decl :
  | element_decl { Element_decl $1 }
  | attlist_decl { Att_list_decl $1 }
  | entity_decl { Entity_decl $1 }
  | notation_decl { Notation_decl $1 }
  | PI { Pi_decl $1 }
  | Comment { Comment_decl $1 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/markup_decl/element_decl */
element_decl :
  ElementName content_spec space_opt { ($1, $2) }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/markup_decl/element_decl/content_spec */
content_spec :
  | NameEmpty { Regexp_empty }
  | NameAny { Regexp_any }
  | children { Regexp_children $1 }
  | mixed { Regexp_mixed $1 }
;

/* Document/Prolog/.../element_decl/content_spec/children */
children :
  | choice regexp_mod_opt { make_regexp_choice $2 $1 }
  | seq regexp_mod_opt { make_regexp_seq $2 $1 }
;

regexp_mod_opt :
  | { None }
  | Plus { Some Plus_mod }
  | Star { Some Star_mod }
  | Question { Some Opt_mod }
;

choice :
  OpenParen cp cp_alternatives1 CloseParen
  { $2 :: $3 }
;
seq :
  OpenParen cp cp_commas1 CloseParen
  { $2 :: $3 }
;

cp :
  | Name regexp_mod_opt { make_regexp_mod $2 (Regexp_name $1) }
  | choice regexp_mod_opt { Regexp_children (make_regexp_choice $2 $1) }
  | seq regexp_mod_opt { Regexp_children (make_regexp_seq $2 $1) }
;

cp_alternatives1 :
  Bar cp cp_alternatives { $2 :: $3 }
;
cp_alternatives :
  | { [] }
  | Bar cp cp_alternatives { $2 :: $3 }
;

cp_commas1 :
  Comma cp cp_commas { $2 :: $3 }
;
cp_commas :
  | { [] }
  | Comma cp cp_commas { $2 :: $3 }
;

/* Document/Prolog/.../element_decl/content_spec/mixed */
mixed :
  | OpenParen PCDATA alternative_names CloseParenStar
    { PCData_alternatives $3 }
  | OpenParen PCDATA alternative_pereferences  CloseParenStar
    { PCData_alternatives_PEReferences $3 }
  | OpenParen PCDATA CloseParen
    { PCData }
;

alternative_names :
  | { [] }
  | alternative_name alternative_names { $1 :: $2 }
;

alternative_name :
  | Bar Name { $2 }
;

alternative_pereferences :
  | { [] }
  | alternative_pereference alternative_pereferences { $1 :: $2 }
;

alternative_pereference :
  | Bar PEReference { $2 }
;

attlist_decl :
  | { "FIXME" }
;
entity_decl :
  | { "FIXME" }
;

notation_decl :
  | { "FIXME" }
;

pubid_literal :
  SystemLiteral { make_pubid_literal $1 }
;

/* Document/Element */
/* [39] element ::=
          EmptyElemTag
        | STag content ETag */
element :
    /* [44] EmptyElemTag ::= '<' Name (S Attribute)* S? '/>' */
  | EmptyElemTag { (*trace "empty_elem_tag"*) Empty_elem_tag $1 }
  | STag content Etag { (*trace "content_elem_tag"*) Stag ($1, $2) }
;

/* [43] content ::=
   CharData? ((element | Reference | CDSect | PI | Comment) CharData?)* */
content :
  | char_data_opt content_tag_star { Content_element ($1, $2) }
;

content_tag_star :
  | { [] }
  | content_tag_star_element content_tag_star { $1 :: $2 }
;

content_tag_star_element:
  | content_element char_data_opt
    {
      $1, $2
    }
;

content_element :
  | element { Child_element $1 }
  | Reference { Child_reference $1 }
  | cd_sect { Child_cd_sect $1 }
  | pi { Child_pi $1 }
  | Comment { Child_pi $1 }
;

content_elem_tag :
  | tag_intro content ETag { make_content_elem_tag $1 $2 $3 }
;

/* [40] STag ::= '<' Name (S Attribute)* S? '>' */
tag_intro :
  | STagStart attributes
    { let tag_content = {
        name = $1;
        attributes = $2
      } in
      let s =
        Format.asprintf "%a@." Xml_ast_print.print_tag_content tag_content in
      trace s tag_content }
;

attributes :
  | { [] }
  | attribute attributes { $1 :: $2 }
;

attribute :
  | Space Name Eq SystemLiteral
    { let attr = make_attribute $2 (make_att_value_literal $4) in
      let s = Format.asprintf "%a@." Xml_ast_print.print_attribute attr in
      trace s attr }
;

/* Document/misc_star */
/* [27] */
misc :
  | Comment { Misc_comment $1 }
  | PI { Misc_pi $1 }
  | Space { Misc_space $1 }
;

misc_star :
  | { [] }
  | misc misc_star { $1 :: $2 }
;

/*

 Local Variables:
  compile-command: "cd .; ./make"
  End:

*/
