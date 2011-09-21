#*********************************************************************#
#                                                                     #
#                        SciCos compiler                              #
#                                                                     #
#            Pierre Weis                                              #
#                                                                     #
#                               INRIA Rocquencourt                    #
#                                                                     #
#  Copyright 2011 INRIA                                               #
#  Distributed only by permission.                                    #
#                                                                     #
#*********************************************************************#

# $Id$

# The list of all the Caml compiled objects to make in this project.
# Each source directory has its specific make variable associated
# with the relevant list of object files.
#
# This file is shared and supposed to be included by
# each make file that needs to link and build a Caml executable.
# See below for a template of make file.

CAML_INCLUDES=\
 -I $(MAIN_DIR)/derive\
 -I $(MAIN_DIR)/basics -I $(MAIN_DIR)/configuration\
 -I $(MAIN_DIR)/parsing -I $(MAIN_DIR)/dast\
 -I $(MAIN_DIR)/inheritance -I $(MAIN_DIR)/split\
 -I $(MAIN_DIR)/translation -I $(MAIN_DIR)/genr_block\
 -I $(MAIN_DIR)/compiler -I $(MAIN_DIR)/driver

DERIVE_BYT_OBJS=\
 lib_print.cmo\

DERIVE_CAML_FILES=\
 format_printer.mli\
 lib_print.mli\
 $(DERIVE_BYT_OBJS:.cmo=.ml)

BASICS_BYT_OBJS=\
 ident_print.cmo\
 name_print.cmo\
 path.cmo\
 path_print.cmo\
 hash_table.cmo\
 hash_table_print.cmo\
 ulist1.cmo\
 mdl_basics_print.cmo\

BASICS_CAML_FILES=\
 ident.mli\
 name.mli\
 path.mli\
 hash_table.mli\
 ulist1.mli\
 mdl_basics.mli\
 $(BASICS_BYT_OBJS:.cmo=.ml)

CONFIGURATION_BYT_OBJS=\
 configuration.cmo\
 mdl_configuration_print.cmo\
 say.cmo\
 arguments.cmo\

CONFIGURATION_CAML_FILES=\
 configuration.mli\
 mdl_configuration.mli\
 say.mli\
 arguments.mli\
 $(CONFIGURATION_BYT_OBJS:.cmo=.ml)

LEX_BYT_OBJS=\
 location.cmo\
 mdl_block_types_print.cmo\
 mdl_lexer.cmo\
 mdl_parse_error.cmo\
 mdl_lex_print.cmo\
 mdl_to_tokens.cmo\

LEX_CAML_FILES=\
 location.mli\
 mdl_to_tokens.mli\
 $(LEX_BYT_OBJS:.cmo=.ml)

PARSE_BYT_OBJS=\
 location_print.cmo\
 mdl_ast_print.cmo\
 mdl_parser.cmo\
 mdl_to_ast.cmo\
 main_gen.cmo\

PARSE_CAML_FILES=\
 location_print.mli\
 mdl_ast.mli\
 mdl_parser.mli\
 mdl_to_ast.mli\
 main_gen.mli\
 $(PARSE_BYT_OBJS:.cmo=.ml)

DAST_BYT_OBJS=\
 mdl_deep_ast_print.cmo\
 mdl_ast_to_deep_ast.cmo\
 mdl_to_deep_ast.cmo\

DAST_CAML_FILES=\
 mdl_deep_ast.mli\
 mdl_ast_to_deep_ast.mli\
 mdl_to_deep_ast.mli\
 $(DAST_BYT_OBJS:.cmo=.ml)

INHERITANCE_BYT_OBJS=\
 mdl_basics_to_explicit_ast.cmo\
 mdl_interface_to_explicit_ast.cmo\
 mdl_implementation_to_explicit_ast.cmo\
 mdl_to_explicit_ast.cmo\
 mdl_basics_explicit_ast_print.cmo\
 mdl_interface_explicit_ast_print.cmo\
 mdl_implementation_explicit_ast_print.cmo\
 mdl_explicit_ast_print.cmo\

INHERITANCE_CAML_FILES=\
 mdl_basics_explicit_ast.mli\
 mdl_basics_to_explicit_ast.mli\
 mdl_interface_explicit_ast.mli\
 mdl_interface_to_explicit_ast.mli\
 mdl_implementation_explicit_ast.mli\
 mdl_implementation_to_explicit_ast.mli\
 mdl_explicit_ast.mli\
 mdl_to_explicit_ast.mli\
 $(INHERITANCE_BYT_OBJS:.cmo=.ml)

SPLIT_BYT_OBJS=\
 mdl_split.cmo\
 mdl_to_split_ast.cmo\

SPLIT_CAML_FILES=\
 mdl_split.mli\
 mdl_to_split_ast.mli\
 $(SPLIT_BYT_OBJS:.cmo=.ml)

TRANSLATION_BYT_OBJS=\
 concat_list.cmo\
 genr_utils.cmo\
 genr_block.cmo\
 mdl_translation.cmo\
 mdl_to_scicos.cmo\
 mdl_to_code.cmo\
 code_to_scicoslab.cmo\

TRANSLATION_CAML_FILES=\
 concat_list.mli\
 genr_utils.mli\
 genr_block.mli\
 mdl_translation.mli\
 mdl_to_scicos.mli\
 mdl_to_code.mli\
 code_to_scicoslab.mli\
 $(TRANSLATION_BYT_OBJS:.cmo=.ml)

include $(MAIN_DIR)/genr_block/Objs.mk

COMPILER_BYT_OBJS=\
 mdl_compile.cmo\

COMPILER_CAML_FILES=\
 mdl_compile.mli\
 $(COMPILER_BYT_OBJS:.cmo=.ml)

DRIVER_BYT_OBJS=\
 driver.cmo\

DRIVER_CAML_FILES=\
 driver.mli\
 $(DRIVER_BYT_OBJS:.cmo=.ml)

############################################################
#
# The following is just a template to inspire new make files
# using the above technology ...
#
# To get the working template remove the string "## " at each
# beginning of line.
############################################################

## # $Id$
## 
## MAIN_DIR=..
## 
## include $(MAIN_DIR)/config/Config.mk
## include $(MAIN_DIR)/Objs.mk
## 
## #CAMLBYTCONFIG=-annot -w A -warn-error Ae -g $(CAMLBYTINCLUDES)
## #CAMLBINCONFIG=-w A -warn-error Ae $(CAMLBININCLUDES)\
## # -unsafe -noassert -inline 10000
## 
## CAML_SOURCES=\
##  mdl_compile.mli mdl_compile.ml
## 
## CAML_FILES=$(CAML_SOURCES)
## 
## CAML_FILES=$(CAMLFILES:.ml=.cmo)
## BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)
## 
## OTHER_BYT_OBJS=\
##  $(BASICS_BYT_OBJS) $(CONF_BYT_OBJS)\
##  $(LEX_BYT_OBJS) $(PARSE_BYT_OBJS)\
##  $(DAST_BYT_OBJS) $(INHERITANCE_BYT_OBJS)\
##  $(SPLIT_BYT_OBJS) $(TRANSLATION_BYT_OBJS)\
##  $(GENR_BLOCK_BYT_OBJS)\
##  $(COMPILER_BYT_OBJS) $(DRIVER_BYT_OBJS)
## 
## OTHER_BIN_OBJS=$(OTHER_BYT_OBJS:.cmo=.cmx)
## 
## LINK_BYT_OBJS=$(OTHER_BYT_OBJS) $(BYT_OBJS)
## LINK_BIN_OBJS=$(LINK_BYT_OBJS:.cmo=.cmx)
## 
## EXE=mdl_compile
## 
## SUB_DIRS=test
## 
## default: $(EXE)
## 
## all: byt bin default
## 
## byt: $(EXE).byt
## 
## $(EXE).byt: $(BYT_OBJS)
## 	$(CAMLC_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)
## 
## bin: $(EXE).bin
## 
## $(EXE).bin: $(BIN_OBJS)
## 	$(CAMLC_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)
## 
## $(EXE): $(EXE).bin
## 	$(CPC) $(EXE).bin $(EXE)
## 
## test:: $(MDL_FILES)
## 	@for i in `cat $(MDL_FILES)`; do \
## 	  echo "--> Test explicit \`\`$$i''" && \
## 	  ./$(EXE) -I $(TEST_DATA_DIR) $(TEST_DATA_DIR)/$$i > $$i.output; \
## 	  IER=$$? && \
## 	  if test $$IER -ne 0; then exit $$IER; fi && \
## 	  echo "<-- Test explicit \`\`$$i'' passed"; \
## 	done
## 
## clean::
## 	$(RM) $(EXE) $(EXE).b* *.output
## 	$(RM) explicit/*.output
## 
## include $(MAIN_DIR)/config/Caml.mk
