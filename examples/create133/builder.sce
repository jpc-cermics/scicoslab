ilib_name  = 'libcreate133' 		// interface library name 


// objects files 

files = 'create133.o';

libs  = [] 				// other libs needed for linking

// table of (scilab_name,interface-name) 

table =['create133',		'create133';
        'show',         'show';]

// do not modify below 
// ----------------------------------------------
ilib_build(ilib_name,table,files,libs)


