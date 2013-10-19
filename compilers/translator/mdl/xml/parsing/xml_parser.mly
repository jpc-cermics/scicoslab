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
  | Some '?' -> Regexp_opt regexp
  | Some '*' -> Regexp_star regexp
  | Some '+' -> Regexp_plus regexp
  | _ -> assert false
;;

(* Should verify 1. [0-9]+ *)
let make_version s = s;;

let make_enc_name s = s;;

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
%token <string> AttValue
%token <string> PEReference

%token <string> CData
%token <string> CharData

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
document : prolog element misc_star
  {
    XML_document {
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
    XML_prolog {
      xml_decl = $1;
      xml_misc_star = $2;
      xml_doc_type_decl = $3;
    }
  }
;

/* Document/Prolog/xmldecl_opt */
xml_decl_opt :
  | { None }
  | xml_decl { Some $1 }
;

xml_decl : XmlDeclStart version_info encoding_decl_opt sd_decl_opt space_opt XmlDeclEnd
  { Xml_decl
      {
        version_info = $2;
        encoding_decl = $3;
        sd_decl = $4;
        space_opt = $5;
      }
  }
;

version_info :
  | Version Eq SystemLiteral { make_version $3 }
;


encoding_decl_opt :
  | { None }
  | encoding_decl { $1 }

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
  { $2, $3 }
;

externalid_opt :
  | { None }
  | externalid { Some $1 }
;
externalid :
  | NameSystem SystemLiteral { ExternalSystemId $2 }
  | NamePublic pubid_literal SystemLiteral { ExternalPublicId $2 $3 }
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
  | markup_decl { $1 }
  | decl_sep { }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/decl_sep */
decl_sep :
  PEReference { $1 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/markup_decl */
markup_decl :
  | element_decl { ElementDecl $1 }
  | attlist_decl { AttListDecl $1 }
  | entity_decl { EntityDecl $1 }
  | notation_decl { NotationDecl $1 }
  | PI { PiDecl $1 }
  | Comment { CommentDecl $1 }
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
  | choice regexp_mod_opt { make_regexp_mod $2 $1)  }
  | seq regexp_mod_opt { make_regexp_mod $2 $1  }
;

regexp_mod_opt :
  | { None }
  | Plus { Some "+" }
  | Star { Some "*" }
;

choice :
  OpenParen cp cp_alternatives1 CloseParen
  { Regexp_choice ($2 :: $3) }
;
seq :
  OpenParen cp cp_commas1 CloseParen
  { Regexp_seq ($2 :: $3) }
;

cp :
  | Name regexp_mod_opt { make_regexp_mod $2 (Regexp_name $1) }
  | choice regexp_mod_opt { make_regexp_mod $2 $1 }
  | seq regexp_mod_opt { make_regexp_mod $2 $1 }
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
  | empty_elem_tag { $1 }
  | content_elem_tag { $1 }
;

/* [44] EmptyElemTag ::= '<' Name (S Attribute)* S? '/>' */
empty_elem_tag :
  | tag_intro Slash { make_empty_elem_tag $1 }
;

content_elem_tag :
  | tag_intro { make_content_elem_tag $1 }
;

/* [40] STag ::= '<' Name (S Attribute)* S? '>' */
tag_intro :
  | STagStart attributes { ($1, $2) }
;

attributes :
  | { [] }
  | attribute attributes { $1 :: $2 }
;

attribute :
  | Space Name Eq AttValue
    {
      make_attribute $2 $4
    }
;

/* Document/misc_star */
/* [27] */
misc :
  | Comment { Misc_comment $1 }
  | PI { Misc_pi $1 }
  | Space { Misc_spcae $1 }
;

misc_star :
  | { [] }
  | misc misc_star { $1 :: $2 }
;

/*

 Local Variables:
  compile-command: "cd ..; make"
  End:

*/
