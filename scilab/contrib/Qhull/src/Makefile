include ./Path.incl

#Define in FCTMEX pairs mexfunction1/mexsource1 mexfunction2/mexsource2 etc
FCTMEX = qhull/mex.c 

#Define in OTHEROBJECTS the needed non-mex .o (or .obj) files. 
OTHEROBJECTS = geom.o qhull.o global.o poly2.o stat.o set.o merge.o mem.o io.o geom2.o poly.o

#Define in LIBRARY the name of th library: prefix lib is compulsory!
LIBRARY = libqhull

include $(SCIDIR)/Makefile.incl

include $(SCIDIR)/Makemex

clean::
	rm -f libqhull.la
	rm -f libqhull.so
	rm -f ./libs


