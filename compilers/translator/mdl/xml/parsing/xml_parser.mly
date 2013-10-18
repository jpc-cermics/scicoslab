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

%}

{

%token Eof
%token OpenBracket
%token CloseBracket
%token OpenParen
%token CloseParen
%token CloseParenStar

%token Question
%token Star
%token Plus
%token Eq
%token Comma
%token Bar

%token XmlDeclStart
%token XmlDeclEnd

%token NameSystem
%token NamePublic
%token NameEmpty
%token NameAny
%token PCData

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

%token <string> StartTag
%token <string> EndTag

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

(* [28] doctypedecl ::=
  '<!DOCTYPE' S Name (S ExternalID)? S? ('[' intSubset ']' S?)? '>' *)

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

xml_decl : XmlDeclStart VERSION_INFO encoding_decl_opt sd_decl_opt space_opt XmlDeclEnd
  { Xml_decl
      {
        version_info = $2;
        encoding_decl = $3;
        sd_decl = $4;
        space_opt = $5;
      }
  }
;

encoding_decl_opt :
  | { None }
  | ENCODING_DECL { Some $1 }
;

sd_decl_opt :
  | { None }
  | SDD_DECL { Some $1 }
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

doctypedecl :
  DocTypeName externalid_opt int_subset_outer_opt
;

int_subset_outer :
  OpenBracket int_subset CloseBracket { $2 }
;

int_subset_outer_opt :
  | { None }
  | int_subset_outer { Some $1 }
;

int_subset :
  | { [] }
  | Space int_subset { $2 }
  | int_subset_elem int_subset { $1 :: $2 }
;
  int_subset_elem :
  | markup_decl {}
  | decl_sep {}
;

decl_sep :
  PEReference { $1 }
;

markup_decl :
  | elementdecl { $1 }
  | attlistdecl { NotationDecl $1 }
  | entitydecl { NotationDecl $1 }
  | notationdecl { NotationDecl $1 }
  | PI { PiDecl $1 }
  | Comment { CommentDecl $1 }
;

elementdecl :
  ElementName content_spec space_opt { ElementDecl ($1, $2) }
;

content_spec :
  | NameEmpty { Regexp_empty }
  | NameAny { Regexp_any }
  | children { Regexp_children $1 }
  | mixed { Regexp_mixed $1 }
;

children :
  | choice regex_mod_opt { Regexp_choice ($1, $2)  }
  | seq regex_mod_opt { Regexp_seq ($1, $2)  }
;

cp :
  | Name regex_mod_opt { make_regexp_mod $2 (Regexp_name $1) }
  | choice regex_mod_opt { make_regexp_mod $2 $1 }
  | seq regex_mod_opt { make_regexp_mod $2 $1 }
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

choice :
  OpenParen cp cp_alternatives1 CloseParen
  { Regexp_choice ($2 :: $3) }
;
seq :
  OpenParen cp cp_commas1 CloseParen
  { Regexp_seq ($2 :: $3) }
;

mixed :
| OpenParen PCData alternative_names CloseParenStar
| OpenParen PCData alternative_pereferences  CloseParenStar
| OpenParen PCData CloseParen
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

externalid :
| NameSystem SystemLiteral { ExternalSystemId $2 }
| NamePublic pubid_literal SystemLiteral { ExternalPublicId $2 $3 }
;

externalid_opt :
| { None }
| externalid { Some $1 }
;

pubid_literal :
  SystemLiteral { make_pubid_literal $1 }
;

/*

 Local Variables:
  compile-command: "cd ..; make"
  End:

*/
