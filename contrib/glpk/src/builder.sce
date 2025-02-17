// This is the builder.sce 
// must be run from this directory

library_name='libglpkmex';     //Interface library name <--> libmex.c

// objects files (no mexfiles here!)
files =[];

// other libs needed for linking (must be shared library names)
libs=[];

// table of [scilab_name,interface-name or mexfile-name, type]
table=['glpkmex','glpkmex','cmex'];
ldflags = "-lglpk";
cflags="-I/usr/include/glpk";
fflags='';
ilib_mex_build(library_name,table,files,libs,'Makelib',ldflags,cflags,fflags)
