%{
(***********************************************************************)
(*                                                                     *)
(*                        Simport                                      *)
(*                                                                     *)
(*            Pierre Weis                                              *)
(*                                                                     *)
(*                               INRIA Rocquencourt                    *)
(*                                                                     *)
(*  Copyright 2010 INRIA                                               *)
(*  Distributed only by permission.                                    *)
(*                                                                     *)
(***********************************************************************)

(* $Id: slx_parser.mly 6062 2013-09-29 20:02:17Z weis $ *)

open Slx_ast;;
open Slx_ast_functions;;
open Slx_parse_error;;

let while_parsing construct =
  Printf.sprintf "while parsing %s" construct
;;

(* Error notification helpers *)
let not_an_integer loc s reason =
  raise (Error (loc, Not_an_integer (s, reason)))
;;

let wrong_integer loc s reason =
  raise (Error (loc, Wrong_integer (s, reason)))
;;

let not_a_boolean loc s reason =
  raise (Error (loc, Not_a_boolean (s, reason)))
;;

let duplicated_defaults_section loc s =
  raise (Error (loc, Duplicated_defaults_section s))
;;

let error loc because =
  raise (Error (loc, because))
;;

(* Basic construction functions *)
%}

%token EOF

%token <string> VERSION_INFO
%token <string> CDATA
%token <string> COMMENT
%token <string> SPACE
%token <string * string> PI

%token XML_DECL_START
%token XML_DECL_END
%token <string> ENCODING_DECL
%token <string> SDD_DECL
%token <string> NDATA_DECL
%token <string * string> DOC_TYPE_DECL

%token <string> IDENT /* Lower/Upper case ident (e.g. x, cos, X, or xY) */

/* Basic constants */

/* Keywords */
token EQ

/* Precedences and associativities. */

%start document
%type <Slx_ast.document> document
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

xml_decl : XML_DECL_START VERSION_INFO encoding_decl_opt sd_decl_opt space_opt XML_DECL_END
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
 | SD_DECL { Some $1 }
;

space_opt :
 | { None }
 | SPACE { Some $1 }
;

/* Document/Prolog/doc_type_decl_opt */
doc_type_decl_opt :
 | { None }
 | doc_type_decl_misc_star { Some $1 }
;

doc_type_decl_misc_star :
  doctypedecl misc_star { $1, $2 }
;

doc_type_decl :
  '<!DOCTYPE' Space Name (Space ExternalID)? Space? ('[' intSubset ']' Space?)? '>'
;

/* Document/Element */
/* [39] */
element :
  | EmptyElemTag
  | STag content ETag
;

/* [Definition: The text between the start-tag and end-tag is called
 the element's content:] */
Content of Elements
[43]
content    ::=
   CharData?
   ((element | Reference | CDSect | PI | Comment) CharData?)*

/* [44] */
EmptyElemTag ::= '<' Name (S Attribute)* S? '/>'

Start_tag
/* [40] */
STag      ::= '<' Name (S Attribute)* S? '>'

/* [41] */
Attribute ::= Name Eq AttValue

End_tag
/* [42] */
ETag      ::= '</' Name S? '>'




content:

/* Document/misc_star */
/* [27] */
misc :
  | COMMENT { $1 }
  | PI    { $1 }
  | SPACE { $1 }
;

misc_star =
  | { [] }
  | misc misc_star { $1 :: $2 }
;

/*

 Local Variables:
  compile-command: "cd ../..; make"
  End:

*/

[31]
extSubsetDecl ::=
  (markupdecl | conditionalSect | DeclSep)*

[61]
conditionalSect ::= includeSect | ignoreSect
[62]
includeSect ::=
  "<![" Space? "INCLUDE" Space? '[' extSubsetDecl "]]>"
[VC: Proper Conditional Section/PE Nesting]
[63]
ignoreSect ::= "<![" Space? "IGNORE" Space? '[' ignoreSectContents* "]]>"
[VC: Proper Conditional Section/PE Nesting]
[64]
ignoreSectContents ::= Ignore ("<![" ignoreSectContents "]]>" Ignore)*
[65]
Ignore ::= Char* - (Char* ("<![" | "]]>") Char*)
