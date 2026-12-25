include ./Path.incl

#Define in FCTMEX pairs mexfunction1/mexsource1 mexfunction2/mexsource2 etc
FCTMEX = sclpsolve/mex.c

#Define in OTHEROBJECTS the needed non-mex .o (or .obj) files. 
# the hash functions of hash.c are provided by liblpsolve55
OTHEROBJECTS = lpsolve.o scilab.o

#Define in LIBRARY the name of th library: prefix lib is compulsory!
LIBRARY = libsclpsolve

include $(SCIDIR)/Makefile.incl

# the Windows dll does not export the hash functions
ifeq ($(EXEEXT),.exe)
OTHEROBJECTS += hash.o
endif

include $(SCIDIR)/Makemex

CPPFLAGS += -DSCILAB
LDFLAGS += -L$(LPSOLVE_LIBDIR) -R$(LPSOLVE_LIBDIR) -llpsolve55
