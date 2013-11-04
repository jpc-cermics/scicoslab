type token =
  | Eof
  | OpenConditionalSect
  | CloseConditionalSect
  | OpenBracket
  | CloseBracket
  | OpenParen
  | CloseParen
  | CloseParenQuestion
  | CloseParenStar
  | CloseParenPlus
  | Question
  | Star
  | Plus
  | Slash
  | Eq
  | Comma
  | Bar
  | XmlDeclStart
  | XmlDeclEnd
  | ExternalIDSystem of (string)
  | ExternalIDPublic of (string * string)
  | PublicID of (string)
  | NameEmpty
  | NameAny
  | PCDATA
  | CDATA
  | ID
  | IDREF
  | IDREFS
  | ENTITY
  | ENTITIES
  | NMTOKEN
  | NMTOKENS
  | REQUIRED
  | IMPLIED
  | FIXED
  | INCLUDE
  | Ignore of (string)
  | VersionInfo of (string)
  | EncodingDecl of (string)
  | SDDecl of (bool)
  | NDataDecl of (string)
  | AttlistName of (string)
  | Space of (string)
  | Comment of (string)
  | NotationName of (string)
  | GEDeclName of (string)
  | PEDeclName of (string)
  | SystemLiteral of (string)
  | PEReference of (string)
  | CharRef of (int32)
  | EntityRef of (string)
  | CData of (string)
  | CharData of (string)
  | NDataName of (string)
  | FirstSTag of (string * (string * Xml_ast.att_value) list)
  | FirstEmptyElemTag of (string * (string * Xml_ast.att_value) list)
  | STag of (string * (string * Xml_ast.att_value) list)
  | EmptyElemTag of (string * (string * Xml_ast.att_value) list)
  | ETag of (string)
  | Name of (string)
  | Nmtoken of (string)
  | DocTypeName of (string)
  | ElementName of (string)
  | PI of (string * string)

val prolog :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Xml_ast.prolog
val element :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Xml_ast.element
val element_after_prolog :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Xml_ast.element
val ext_subset :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Xml_ast.ext_subset
