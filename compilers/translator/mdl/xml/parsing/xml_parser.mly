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

(* FIXME: Should verify 1. [0-9]+ *)
let make_version s = s;;

(* FIXME: validity checks. *)
let make_enc_name s = s;;

let not_implemented s =
  failwith (Format.sprintf "Xml_parser.%s not implemented" s)
;;

(* FIXME: validity checks. *)
let make_pubid_literal s = s
;;

(* FIXME: should check validity of the system literal. *)
let make_xml_name nm_token = nm_token;;
(* FIXME: validity checks. *)
let make_att_value_literal s = s;;
(* FIXME: validity checks. *)
let make_entity_value_literal s = s;;

let make_tag (tag_name, tag_attributes)=
  let make_attribute (attr_name, attr_val) =
    let attr_val = make_att_value_literal  attr_val in
    {
      tag_attribute_name = attr_name;
      tag_attribute_value = attr_val;
    } in
  let attrs = List.map make_attribute tag_attributes in
  {
    tag_name = tag_name;
    tag_attributes = attrs;
  }
;;

let make_empty_element_tag tag =
  Empty_element_tag (make_tag tag)
;;

let make_content_element_tag tag children etag =
  let tag = make_tag tag in
  if tag.tag_name <> etag then
    not_implemented "make_content_elem_tag not corresponding ETag error"
  else
    Content_element_tag (tag, children)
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

let make_sdd_decl = function
  | "yes" -> true
  | "no" -> false
(* FIXME: find the location of the token in the grammar rule *)
  | s ->
    failwith (Printf.sprintf "Invalid boolean %S" s)
(*    raise (Xml_lexer.Error (
        Xml_lexer.Invalid_boolean s, Location.none, Location.none))
*)
;;

let make_xml_decl vi enc_opt sd_opt =
  Xml_decl
    {
      version_info = vi;
      encoding_decl = enc_opt;
      sd_decl = sd_opt;
    }
;;

let make_pi (tgt, instrs) =
  {
    pi_target = tgt;
    pi_instrs = instrs;
  }
;;

%}

%token Eof
%token OpenConditionalSect
%token OpenBracket
%token CloseBracket
%token OpenParen
%token CloseParen
%token CloseParenStar
%token CloseConditionalSect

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
%token CDATA
%token ID
%token IDREF
%token IDREFS
%token ENTITY
%token ENTITIES
%token NMTOKEN
%token NMTOKENS
%token REQUIRED
%token IMPLIED
%token FIXED

%token INCLUDE
%token IGNORE

%token Version
%token Encoding
%token Standalone

%token <string> AttlistName
%token <string> Reference
%token <string> Space
%token <string> Comment
%token <string> NotationName
%token <string> GEDeclName
%token <string> PEDeclName

%token <string> SystemLiteral
%token <string> PEReference

%token <string> CData
%token <string> CharData
%token <string> NDataName

%token <string * (string * string) list> STag
%token <string * (string * string) list> EmptyElemTag

%token <string> ETag

%token <string> Name
%token <string> Nmtoken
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
    Xml_prolog {
      xml_decl = $1;
      xml_misc_star = misc_star;
      xml_doc_type_decl = xml_doc_type_decl;
    }
  }
;

/* Document/Prolog/xmldecl_opt */
xml_decl_opt :
  | { None }
  | xml_decl { Some $1 }
;

xml_decl :
  | XmlDeclStart version_info encoding_decl_opt sdd_decl_opt XmlDeclEnd
    { make_xml_decl $2 $3 $4 }
;

version_info :
  | Version Eq SystemLiteral { make_version $3 }
;

encoding_decl_opt :
  | { None }
  | encoding_decl { Some $1 }
;

/* [80] EncodingDecl ::= S 'encoding' Eq ('"' EncName '"' | "'" EncName "'") */
/* EncName ::= SystemLiteral with some constraints. */
encoding_decl :
  | Encoding Eq SystemLiteral
    { make_enc_name $3 }
;

sdd_decl_opt :
  | { None }
  | sdd_decl { Some $1 }
;

sdd_decl :
  | Standalone Eq SystemLiteral
    { make_sdd_decl $3 }
;

/* Document/Prolog/doc_type_decl_opt */
doc_type_decl_opt :
  | { None }
  | doc_type_decl misc_star { Some ($1, $2) }
;

doc_type_decl :
  | DocTypeName external_id_opt int_subset_outer_opt
  {
    Doc_type_decl {
      doctype_name = $1;
      external_id = $2;
      int_subset = $3;
    }
  }
;

external_id_opt :
  | { None }
  | external_id { Some $1 }
;

external_id :
  | NameSystem SystemLiteral { System $2 }
  | NamePublic pubid_literal SystemLiteral { Public ($2, $3) }
;

public_id :
  | NamePublic pubid_literal { $2 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset_outer_opt */
int_subset_outer_opt :
  | { None }
  | int_subset_outer { Some $1 }
;

int_subset_outer :
  OpenBracket int_subset CloseBracket { $2 }
;

/*
  The rules for intSubset is:

  [28b] intSubset ::= (markupdecl | DeclSep)*
  [28a] DeclSep   ::= PEReference | S

  We compress those two rules into:
  intSubset ::= (markupdecl | PEReference | S)*

*/
int_subset :
  | { [] }
  | int_subset_elem int_subset { $1 :: $2 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem */
int_subset_elem :
  | markup_decl { Markup_decl $1 }
  | PEReference { Pe_reference_decl $1 }
  | Space { Space_decl $1 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/markup_decl */
markup_decl :
  | element_decl { $1 }
  | attlist_decl { $1 }
  | entity_decl { Entity_decl $1 }
  | notation_decl { $1 }
  | PI { Pi_decl (make_pi $1) }
  | Comment { Comment_decl $1 }
;

/* Document/Prolog/doc_type_decl_opt/int_subset/insubset_elem/markup_decl/element_decl */
element_decl :
  | ElementName content_spec
    { Element_decl ($1, $2) }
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
  | OpenParen cp cp_alternatives1 close_paren_regexp_mod_opt
    { make_regexp_choice $4 ($2 :: $3) }
  | OpenParen cp cp_commas1 close_paren_regexp_mod_opt
    { make_regexp_seq $4 ($2 :: $3) }
;

close_paren_regexp_mod_opt :
  | CloseParen regexp_mod_opt { $2 }
  | CloseParenStar { Some Star_mod }

regexp_mod_opt :
  | { None }
  | Plus { Some Plus_mod }
  | Star { Some Star_mod }
  | Question { Some Opt_mod }
;

cp :
  | Nmtoken regexp_mod_opt
    { make_regexp_mod $2 (Regexp_name (make_xml_name $1)) }
  | OpenParen cp cp_alternatives1 close_paren_regexp_mod_opt
    { Regexp_children (make_regexp_choice $4 ($2 :: $3)) }
  | OpenParen cp cp_commas1 close_paren_regexp_mod_opt
    { Regexp_children (make_regexp_seq $4 ($2 :: $3)) }
;

cp_alternatives1 :
  | Bar cp cp_alternatives { $2 :: $3 }
;
cp_alternatives :
  | { [] }
  | Bar cp cp_alternatives { $2 :: $3 }
;

cp_commas1 :
  | Comma cp cp_commas { $2 :: $3 }
;
cp_commas :
  | { [] }
  | Comma cp cp_commas { $2 :: $3 }
;

/* Document/Prolog/.../element_decl/content_spec/mixed */
/* The rule given in w3 xml recommandation is
   [51] Mixed ::= '(' S? '#PCDATA' (S? '|' S? Name)* S? ')*'
                | '(' S? '#PCDATA' S? ')'

   However,the example given in w3 xml recommandation leads to add a rule for
   PEReferences lists as in:
   [51bis] Mixed ::= '(' S? '#PCDATA' (S? '|' S? Name)* S? ')*'
                   | '(' S? '#PCDATA' (S? '|' S? PEReference)* S? ')*'
                   | '(' S? '#PCDATA' S? ')'
   Now to avoid confusion between empty list of name and pereference, we use:
   [51bis] Mixed ::= '(' S? '#PCDATA' S? ')*'
                  | '(' S? '#PCDATA' (S? '|' S? Name)+ S? ')*'
                  | '(' S? '#PCDATA' (S? '|' S? PEReference)+ S? ')*'
                  | '(' S? '#PCDATA' S? ')'
 */
mixed :
  | OpenParen PCDATA CloseParenStar
    { PCData_empty }
  | OpenParen PCDATA alternative_names1 CloseParenStar
    { PCData_alternatives $3 }
  | OpenParen PCDATA alternative_pereferences1  CloseParenStar
    { PCData_alternatives_PEReferences $3 }
  | OpenParen PCDATA CloseParen
    { PCData }
;

alternative_names1 :
  | alternative_name alternative_names { $1 :: $2 }
;

alternative_names :
  | { [] }
  | alternative_name alternative_names { $1 :: $2 }
;

alternative_name :
  | Bar Name { $2 }
;

alternative_pereferences1 :
  | alternative_pereference alternative_pereferences { $1 :: $2 }
;

alternative_pereferences :
  | { [] }
  | alternative_pereference alternative_pereferences { $1 :: $2 }
;

alternative_pereference :
  | Bar PEReference { $2 }
;

attlist_decl :
  | AttlistName att_def_list  { Attlist_decl ($1, $2) }
;

att_def_list :
  | { [] }
  | att_def att_def_list
    { $1 :: $2 }
;

att_def :
  | Name att_type att_default
    {
      {
        att_def_name = $1;
        att_def_type = $2;
        att_def_default = $3;
      }
    }
;

att_type :
  | CDATA { String_type }
  | tokenized_type { Tokenized_type $1 }
  | enumerated_type { Enumerated_type $1 }
;

tokenized_type :
  | ID { Kid }
  | IDREF { Kidref }
  | IDREFS { Kidrefs }
  | ENTITY { Kentity }
  | ENTITIES { Kentities }
  | NMTOKEN { Knmtoken }
  | NMTOKENS { Knmtokens }
;

enumerated_type :
  | notation_type { $1}
  | enumeration_type { $1}
;

notation_type :
  | NotationName or_names CloseParen
    { Notation_type ($1, $2) }
;

or_names :
  | { [] }
  | Bar Nmtoken or_names
    { make_xml_name $2 :: $3 }
;

or_nmtokens :
  | { [] }
  | Bar Nmtoken or_nmtokens
    { $2 :: $3 }
;

/* [59] Enumeration ::= '(' S? Nmtoken (S? '|' S? Nmtoken)* S? ')' */
enumeration_type :
  | OpenParen Nmtoken or_nmtokens CloseParen
    { Enumeration_type ($2, $3) }
;

att_default :
  | REQUIRED { Required }
  | IMPLIED { Implied }
  | FIXED att_value { Fixed_att_value $2 }
  | att_value { Att_value $1 }
;

att_value :
  | SystemLiteral { make_att_value_literal $1 }
;

entity_decl :
  | GEDeclName gentity_def { Ge_decl ($1, $2) }
  | PEDeclName pentity_def { Pe_decl ($1, $2) }
;

gentity_def :
  | entity_value { Gentity_value $1 }
  | external_id ndata_decl_opt { Gentity_external_id ($1, $2) }
;

ndata_decl_opt :
  | { None }
  | ndata_decl { Some $1 }
;

ndata_decl :
  | NDataName { $1 }
;

pentity_def :
  | entity_value { Pentity_value $1 }
  | external_id { Pentity_external_id $1 }
;

entity_value :
  | SystemLiteral { make_entity_value_literal $1 }
;

/* [82] NotationDecl ::= '<!NOTATION' S Name S (ExternalID | PublicID) S? '>'
   [83] PublicID     ::= 'PUBLIC' S PubidLiteral */
notation_decl :
  | NotationName external_id { Notation_decl ($1, External_id $2) }
  | NotationName public_id { Notation_decl ($1, Public_id $2) }
;

pubid_literal :
  SystemLiteral { make_pubid_literal $1 }
;

/* Document/Element */
/* [39] element ::= EmptyElemTag
                  | STag content ETag */
element :
    /* [44] EmptyElemTag ::= '<' Name (S Attribute)* S? '/>' */
  | EmptyElemTag
    { make_empty_element_tag $1 }
  | STag content ETag
    { make_content_element_tag $1 $2 $3 }
;

/* [43] content ::=
   CharData?
   ((element | Reference | CDSect | PI | Comment)
    CharData?)* */
content :
  | char_data_opt content_tag_star { Element_content ($1, $2) }
;

char_data_opt  :
  | { None }
  | CharData { Some (Char_data $1) }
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
    /* Start by Empty_elem_tag or STag */
  | element { Child_element $1 }
  | Reference { Child_reference $1 }
  | CData { Child_cd_sect $1 }
    /* Start by <? */
  | PI { Child_pi (make_pi $1) }
    /* Start by <-- */
  | Comment { Child_comment $1 }
;

/* Document/misc_star */
/* [27] */
misc :
  | Comment { Misc_comment $1 }
  | PI { Misc_pi (make_pi $1) }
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
