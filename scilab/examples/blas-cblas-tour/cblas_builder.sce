//Simple linux example: calling dcopy function in the blas library.
//The user has to provide the file dcopy_gate.c and this builder file
//ilib_build buils the shared library (here lib_blas_ex.so), the file 'Makelib'
//(run make -f Makelib), the file loader.sce (run loader.sce)
ilib_name='libcblas_ex';     // interface library name 

files=['cblas_dcopy_gate.o'];      // objects files 

libs=[];   // other libs needed for linking

table=['cblas_dcopy','cblas_dcopy_gate'];       // table of (scilab_name,interface-name) 

ldflags = "";
cflags ="`pkg-config --libs --cflags cblas`";  //required since cblas is not linked with scilab
fflags ="";

makefile_name='Makelib';   //the default 
// do not modify below 
// ----------------------------------------------
ilib_build(ilib_name,table,files,libs,makefile_name,ldflags,cflags,fflags)
