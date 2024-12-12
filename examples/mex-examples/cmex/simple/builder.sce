// This is the builder.sce 
// must be run from this directory

library_name='libmex';     //Interface library name <--> libmex.c

// objects files (but do not give mexfiles here)
files = [];

// other libs needed for linking (must be shared library names)
libs  = [];				

// table of (scilab_name,interface-name or mexfile-name, type)
table=['scimex','mexfct','cmex'];

ilib_mex_build(library_name,table,files,libs,'Makelib','','','')
