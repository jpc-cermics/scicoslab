#include "mex.h"
/*   function fct(x)
     disp(x)
     endfunction
     mxcreatestring()   */
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs, mxArray *prhs[])
{
 mxArray    *array_ptr;
 int mlhs=1;int mrhs=1;
 mxArray *output_array[2], *input_array[2];
 const char  idiom[] = "Someone loves Scilab!";
 
 /* Create a string array. */
 array_ptr = mxCreateString(idiom);
 input_array[0] = (mxArray *)prhs[0];
 input_array[0] = array_ptr;
  mexCallSCILAB(mlhs, output_array, mrhs, input_array, "fct");
   plhs[0]=output_array[0];
}
