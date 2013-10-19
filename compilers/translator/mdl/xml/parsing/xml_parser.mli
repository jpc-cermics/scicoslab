type token =
  | Eof
  | OpenBracket
  | CloseBracket
  | OpenParen
  | CloseParen
  | CloseParenStar
  | Question
  | Star
  | Plus
  | Slash
  | Eq
  | Comma
  | Bar
  | XmlDeclStart
  | XmlDeclEnd
  | NameSystem
  | NamePublic
  | NameEmpty
  | NameAny
  | PCDATA
  | Version
  | Encoding
  | Standalone
  | Space of (string)
  | Comment of (string)
  | SystemLiteral of (string)
  | AttValue of (string)
  | PEReference of (string)
  | CData of (string)
  | CharData of (string)
  | STagStart of (string)
  | ETag of (string)
  | Name of (string)
  | AltName of (string)
  | DocTypeName of (string)
  | ElementName of (string)
  | PI of (string * string)

val document :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Xml_ast.document
