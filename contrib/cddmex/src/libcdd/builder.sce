// Demo file for ext1c example 
// builder code for libcdd 
link_name = 'cdd' ;  	// functions to be added to the call table 
		        // the first entry point gives the name of the library 
			// note here that cdd is not an entry point 
			// thus the generated loader.sce will not work 
			// but it does not matter since we will use an other 
			// loader.sce (../loader.sce) 

flag  = "c";			// ext1c is a C function 
files=['cddcore.o';'cddio.o';'cddlib.o';'cddlp.o';'cddmp.o';'cddproj.o';'setoper.o'];
libs  = [];			// other libs needed for linking 

// the next call generates files (Makelib,loader.sce) used
// for compiling and loading ext1c and performs the compilation

ilib_for_link(link_name,files,libs,flag);
