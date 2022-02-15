#include "mex.h"
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 double  imag_scalar; 
 double *ptr_to_start_of_imag_data;

    ptr_to_start_of_imag_data = mxGetPi(prhs[0]); 
    imag_scalar = *ptr_to_start_of_imag_data;
    mexPrintf("The first imag element is %g\n", imag_scalar);
}
