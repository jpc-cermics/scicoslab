#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 double value;

 /* If array is empty, it would not be good to access it. */ 
   if (mxIsEmpty(prhs[0]))  
      mexErrMsgTxt("You cannot pass an empty array.\n");
   else {
      value = mxGetScalar(prhs[0]);
      mexPrintf("First real value is %g\n", value);
   }
}

