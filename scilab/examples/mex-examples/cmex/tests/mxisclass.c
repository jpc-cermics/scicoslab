#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 bool  well_is_it;

   well_is_it = mxIsClass(prhs[0], "double");
   if (well_is_it)
     mexPrintf("Argument is of class double.\n");
   else
     mexErrMsgTxt("First argument must be an array of double's"); 
}
