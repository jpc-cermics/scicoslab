type token =
  | EOF
  | END
  | IDENT of (string)
  | PARAM of (string)
  | DOT_OP of (string)
  | FLOAT of (string)
  | STRING of (string)
  | TILDA_OP of (string)
  | BANG_OP of (string)
  | HAT_OP of (string)
  | STAR_STAR_OP of (string)
  | DOT_QUOTE_OP of (string)
  | DOT_HAT_OP of (string)
  | DOT_STAR_OP of (string)
  | DOT_SLASH_OP of (string)
  | DOT_BACKSLASH_OP of (string)
  | STAR_OP of (string)
  | SLASH_OP of (string)
  | BACKSLASH_OP of (string)
  | PERCENT_OP of (string)
  | PLUS_OP of (string)
  | DASH_OP of (string)
  | LT_OP of (string)
  | GT_OP of (string)
  | EQ_OP of (string)
  | NE_OP of (string)
  | BAR_OP of (string)
  | AMPER_OP of (string)
  | BAR_BAR_OP of (string)
  | AMPER_AMPER_OP of (string)
  | QUOTE
  | COLON
  | COLON_EQUAL
  | DOLLAR
  | COMMA
  | SEMI
  | LPAREN
  | RPAREN
  | LBRACKET
  | RBRACKET
  | LBRACE
  | RBRACE
  | IF
  | THEN
  | ELSE
  | FI
  | DOT
  | DOT_IF
  | DOT_THEN
  | DOT_ELSE
  | DOT_FI

val file :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Mbd_ast.command list
val expr :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Mbd_ast.expression
