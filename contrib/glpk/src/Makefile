include ./Path.incl

#Define in FCTMEX pairs mexfunction1/mexsource1 mexfunction2/mexsource2 etc
# the source is glpkmex.cpp (see below) but Makemex only knows .c and .F
FCTMEX = glpkmex/glpkmex.c

#Define in OTHEROBJECTS the needed non-mex .o (or .obj) files. 
OTHEROBJECTS =

#Define in LIBRARY the name of th library: prefix lib is compulsory!
LIBRARY = libglpkmex

include $(SCIDIR)/Makefile.incl

include $(SCIDIR)/Makemex

LDFLAGS += $(GLPK_LIBS)

glpkmex.lo: glpkmex.cpp lpx.cpp lpx.h glpkfun.h glpksets.h
	@echo "compiling $< "
	@$(LIBTOOL) --tag=CXX --mode=compile $(QUIET) $(CXX) $(INCLUDES) $(CPPFLAGS) $(CXX_OPTIONS) $(GLPK_CFLAGS) -DmexFunction=$(MEX) -c $<

# Makemex does not relink when a mex file changes
$(LIBRARY).la : glpkmex.lo
