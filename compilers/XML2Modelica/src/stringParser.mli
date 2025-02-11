type token =
  | STRING of (
# 27 "src/stringParser.mly"
        string
# 6 "src/stringParser.mli"
)
  | EOF

val parse_string :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> string
