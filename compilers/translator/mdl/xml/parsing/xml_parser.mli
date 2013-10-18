type token =
  | EOF
  | VERSION_INFO of (string)
  | CData of (string)
  | Comment of (string)
  | Space of (string)
  | PI of (string * string)
  | XML_DECL_START
  | XML_DECL_END
  | ENCODING_DECL of (string)
  | SDD_DECL of (string)
  | NDATA_DECL of (string)
  | DOC_TYPE_DECL of (string * string)
  | Name of (string)
  | STagStart of (string)
  | ETag of (string)
  | EmptyTagEnd
  | STagEnd
  | AttValue of (string)
  | Eq of (string)
;;
