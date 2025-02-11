type token =
  | IDENT of (
# 35 "src/xMLParser.mly"
        string
# 6 "src/xMLParser.mli"
)
  | UNSIGNED_INTEGER of (
# 38 "src/xMLParser.mly"
        string
# 11 "src/xMLParser.mli"
)
  | UNSIGNED_NUMBER of (
# 38 "src/xMLParser.mly"
        string
# 16 "src/xMLParser.mli"
)
  | STRING of (
# 38 "src/xMLParser.mly"
        string
# 21 "src/xMLParser.mli"
)
  | MODEL_TAG
  | MODEL_END_TAG
  | NAME_TAG
  | NAME_END_TAG
  | ELEMENTS_TAG
  | ELEMENT_STRUCT_TAG
  | ELEMENT_STRUCT_SUBNODES_TAG
  | ELEMENT_STRUCT_SUBNODES_END_TAG
  | ELEMENT_STRUCT_END_TAG
  | ELEMENT_TERMINAL_TAG
  | ELEMENT_TERMINAL_KIND_TAG
  | ELEMENT_TERMINAL_KIND_END_TAG
  | ELEMENT_TERMINAL_ID_TAG
  | ELEMENT_TERMINAL_ID_END_TAG
  | ELEMENT_TERMINAL_END_TAG
  | ELEMENTS_END_TAG
  | EQUATIONS_TAG
  | EQUATIONS_END_TAG
  | WHEN_CLAUSES_TAG
  | WHEN_CLAUSES_END_TAG
  | ELEMENT_TERMINAL_OUTPUT_TAG
  | ELEMENT_TERMINAL_SELECT_TAG
  | ELEMENT_TERMINAL_COMMENT_VALUE_TAG of (
# 48 "src/xMLParser.mly"
        string
# 48 "src/xMLParser.mli"
)
  | ELEMENT_TERMINAL_INITIAL_VALUE_VALUE_TAG of (
# 48 "src/xMLParser.mly"
        string
# 53 "src/xMLParser.mli"
)
  | ELEMENT_TERMINAL_NOMINAL_VALUE_VALUE_TAG of (
# 49 "src/xMLParser.mly"
        string
# 58 "src/xMLParser.mli"
)
  | ELEMENT_TERMINAL_FIXED_VALUE_TAG of (
# 49 "src/xMLParser.mly"
        string
# 63 "src/xMLParser.mli"
)
  | EQUATION_VALUE_TAG of (
# 50 "src/xMLParser.mly"
        string
# 68 "src/xMLParser.mli"
)
  | WHEN_CLAUSE_VALUE_TAG of (
# 50 "src/xMLParser.mly"
        string
# 73 "src/xMLParser.mli"
)
  | ERROR
  | EOF

val xML_definition_eof :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> XMLTree.t
