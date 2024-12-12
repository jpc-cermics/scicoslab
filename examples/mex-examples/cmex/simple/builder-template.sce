//Variables
//library_name,
//table=[scilab_function_name,mexfile_name,mexcode],
//files (possibly [])
//libs  (possibly [])
//must be defined.
library_name='libmex';    //prefix lib is compulsory
scilab_function_name='scimex';
mexfile_name='mexfct';
mexcode='cmex';  //mexfct.c is C code
files=[];       //Additional files 
libs=[];        //Additional libraries 

//Variables
//makefile_name and x_flags can be omitted.
makefile_name='Makelib';  //The default.
ld_flags='';    //linker flags (if any)
C_flags='';     //C flags (optional)
F_flags='';     //F flags (optional)

ilib_mex_build(library_name,...
[scilab_function_name,mexfile_name,mexcode],...
files,libs,makefile_name,ld_flags,C_flags,F_flags);
