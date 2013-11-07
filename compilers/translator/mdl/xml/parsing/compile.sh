#!/bin/sh

set -x

MAIN_DIR=../..

INCLUDES="-I $MAIN_DIR/basics -I $MAIN_DIR/configuration\
 -I $MAIN_DIR/derive -I test"

FLAGS="-g -annot -w A -warn-error A $INCLUDES"

ocamlc.opt -c $FLAGS intercal.mli &&
ocamlc.opt -c $FLAGS intercal.ml &&
ocamlprintc intercal.mli &&
ocamlc.opt -c $FLAGS intercal_print.ml &&
ocamlc.opt -c $FLAGS xml_basics_ast.mli &&
ocamlc.opt -c $FLAGS xml_basics_ast.ml &&
ocamlprintc xml_basics_ast.mli &&
ocamlc.opt -c $FLAGS xml_basics_ast_print.ml &&
ocamlc.opt -c $FLAGS xml_ast.mli &&
ocamlprintc xml_ast.mli &&
ocamlc.opt -c $FLAGS xml_ast_print.ml &&
ocamlyacc -v xml_parser.mly &&
ocamlc.opt -c $FLAGS xml_parser.mli &&
ocamlc.opt -c $FLAGS xml_parser.ml &&
ocamlprintc xml_parser.mli &&
ocamlc.opt -c $FLAGS xml_parser_print.ml &&
ocamlc.opt -c $FLAGS xml_lexer_types.mli &&
ocamlprintc xml_lexer_types.mli &&
ocamlc.opt -c $FLAGS xml_lexer_types_print.ml &&
ocamllex.opt xml_lexer.mll &&
ocamlc.opt -c $FLAGS xml_lexer.ml &&
ocamlc.opt -c $FLAGS xml_to_tokens.mli &&
ocamlc.opt -c $FLAGS xml_to_tokens.ml &&
ocamlc.opt -c $FLAGS test/main_gen.mli &&
ocamlc.opt -c $FLAGS test/main_gen.ml &&
ocamlc.opt -c $FLAGS test/main.ml &&

ocamlc.opt -o xml_lex $FLAGS\
  lib_print.cmo path.cmo ulist1_print.cmo configuration.cmo arguments.cmo\
  intercal.cmo intercal_print.cmo xml_basics_ast.cmo xml_basics_ast_print.cmo xml_ast_print.cmo\
  xml_lexer_types_print.cmo xml_lexer.cmo xml_to_tokens.cmo\
  xml_parser_error.cmo xml_parser.cmo \
  xml_parser_print.cmo test/main_gen.cmo test/main.cmo &&

rm -f element_lex full_lex parse prolog_lex start_lex &&
ln -s xml_lex element_lex &&
ln -s xml_lex full_lex &&
ln -s xml_lex parse &&
ln -s xml_lex prolog_lex &&
ln -s xml_lex start_lex &&

set +x || {
    set +x &&
    false
}
