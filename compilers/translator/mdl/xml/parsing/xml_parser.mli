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
  | Eq
  | Comma
  | Bar

  | NameSystem
  | NamePublic
  | NameEmpty
  | NameAny
  | PCData

  | XmlDeclStart
  | XmlDeclEnd
  | Version
  | Encoding
  | Standalone

  | Space of string
  | Comment of string

  | SystemLiteral of string
  | AttValue of string
  | PEReference of string

  | CData of string
  | CharData of string

  | StartTag of string
  | EndTag of string

  | Name of string
  | AltName of string
  | DocTypeName of string
  | ElementName of string

  | PI of (string * string)

(*
  | VERSION_INFO of (string)
  | XML_DECL_START
  | XML_DECL_END
  | ENCODING_DECL of (string)
  | SDD_DECL of (string)
  | NDATA_DECL of (string)
  | DOC_TYPE_DECL of (string * string)
  | STagStart of (string)
  | ETag of (string)
  | EmptyTagEnd
  | STagEnd
  | Eq of (string)
;;
*)
