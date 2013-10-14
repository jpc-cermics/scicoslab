type token =
| EOF
| SLASH
| EQUAL
| OPENING
| CLOSING
| AUTOCLOSING
| QUOTE
| IDENT of string
| ATTRIBUTE of string
| TEXT of string
