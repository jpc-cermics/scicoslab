BASICS_BYT_OBJS=\
 basics/lib_pp.cmo\
 basics/ident.cmo\
 basics/name.cmo\
 basics/path.cmo\
 basics/hash_table.cmo\
 basics/hash_table_print.cmo\
 basics/ulist1.cmo\
 basics/mdl_basics_print.cmo\

 basics/hash_table_print.ml: basics/hash_table.mli
	ocamlprintc $<

 basics/mdl_basics_print.ml: basics/mdl_basics.mli
	ocamlprintc $<

BASICS_MLI_FILES=\
 basics/lib_pp.mli\
 basics/ident.mli\
 basics/name.mli\
 basics/path.mli\
 basics/hash_table.mli\
 basics/hash_table_print.mli\
 basics/ulist1.mli\
 basics/mdl_basics.mli\
 basics/mdl_basics_print.mli\

BASICS_ML_FILES=\
 $(BASICS_BYT_OBJS:.cmo=.ml)

EMBEDDED_BYT_OBJS=\
 embedded_ast_print.cmo\
 embedded_ast_pprint.cmo\
 embedded_lexer.cmo\
 embedded_parser.cmo\
 embedded_scoping.cmo\
 embedded_transl.cmo\
 embedded_deep_ast_print.cmo\
 embedded_deep_ast_pprint.cmo\
 embedded_splice_ast_print.cmo\
 embedded_splice_ast_pprint.cmo\
 embedded_splicing.cmo\
 embedded_polish.cmo\
 embedded_print_polish.cmo\
 embedded_treat.cmo\
 embedded_main.cmo\

EMBEDDED_MLI_FILES=\
 embedded_ast.mli\
 embedded_ast_print.mli\
 embedded_deep_ast_print.mli\
 embedded_deep_ast_pprint.mli\
 embedded_scoping.mli\
 embedded_deep_ast.mli\
 embedded_ast_print.mli\
 embedded_splice_ast_print.mli\
 embedded_splice_ast_pprint.mli\
 embedded_treat_embedded.mli\

EMBEDDED_ML_FILES=\
 $(EMBEDDED_BYT_OBJS:.cmo=.ml)

ML_FILES=\
 $(BASICS_ML_FILES)\
 $(EMBEDDED_ML_FILES)

MLI_FILES=\
 $(BASICS_MLI_FILES)\
 $(EMBEDDED_MLI_FILES)

CAML_FILES=\
 $(MLI_FILES)\
 $(ML_FILES)\
