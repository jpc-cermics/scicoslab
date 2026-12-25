include ./Path.incl

#Define in FCTMEX pairs mexfunction1/mexsource1 mexfunction2/mexsource2 etc
FCTMEX = cddmex/cddmex.c 

#Define in OTHEROBJECTS the needed non-mex .o (or .obj) files. 
OTHEROBJECTS = cddcore.o cddio.o cddlib.o cddlp.o cddmp.o cddproj.o setoper.o

#Define in LIBRARY the name of th library: prefix lib is compulsory!
LIBRARY = libcddmex


include $(SCIDIR)/Makefile.incl

include $(SCIDIR)/Makemex
