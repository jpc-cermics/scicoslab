set -x

MAIN_DIR=../..

FLAGS="-I $MAIN_DIR/basics -I $MAIN_DIR/configuration"

ocamlc -c xml_ast.mli &&
ocamlc -c xml_parser.mli &&
ocamllex xml_lexer.mll &&
ocamlc -c $FLAGS xml_lexer.ml &&
ocamlc -c $FLAGS xml_to_tokens.mli &&
ocamlc -c $FLAGS xml_to_tokens.ml &&
ocamlc -c $FLAGS test/main.ml &&

ocamlc  $FLAGS path.cmo configuration.cmo xml_lexer.cmo xml_to_tokens.cmo test/main.cmo

set +x
