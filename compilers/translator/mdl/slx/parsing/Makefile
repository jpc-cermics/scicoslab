EXTDEP=\
 ../../basics/path.cmo\
 ../../configuration/configuration.cmo\
 ../../configuration/say.cmo

.PHONY: all clean
.SUFFIXES: .cmi .cmo .ml .mll .mly

all: test

clean:
	rm -f test *~ *.annot *.cmi *.cmo slx_lexer.ml

test: slx_lexer.cmo test.cmo
	ocamlc.opt -annot -o $@ $(EXTDEP) $^

.ml.cmi:
	ocamlc.opt -I ../../configuration -annot -c -g $<

.ml.cmo:
	ocamlc.opt -I ../../configuration -annot -c -g $<

.mll.ml:
	ocamllex.opt $<

.mly.ml:
	ocamlyacc $<

slx_lexer.cmo: tmp_ast.cmo
test.cmo: slx_lexer.cmo
