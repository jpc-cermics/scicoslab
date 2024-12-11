val parse :
  string -> (Lexing.lexbuf -> Parser.token) -> Lexing.lexbuf -> ParseTree.t
