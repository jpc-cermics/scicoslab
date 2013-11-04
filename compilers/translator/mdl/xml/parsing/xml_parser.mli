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
  | IGNORE
  | VersionInfo of (string)
  | EncodingDecl of (string)
  | SDDecl of (string)
  | NDataDecl of (string)
  | AttlistName of (string)
  | Reference of (string)
  | Space of (string)
  | Comment of (string)
  | NotationName of (string)
  | GEDeclName of (string)
  | PEDeclName of (string)
  | SystemLiteral of (string)
  | PEReference of (string)
  | CData of (string)
  | CharData of (string)
  | NDataName of (string)
  | Ignore of (string)
  | FirstSTag of (string * (string * string) list)
  | FirstEmptyElemTag of (string * (string * string) list)
  | STag of (string * (string * string) list)
  | EmptyElemTag of (string * (string * string) list)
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
