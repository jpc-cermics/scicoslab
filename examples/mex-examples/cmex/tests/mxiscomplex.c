#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
   if (mxIsComplex(prhs[0])) 
     /* Get starting address of real data in input array. */
     mexPrintf("Yes, complex.\n");
   else
      mexErrMsgTxt("First argument must be complex."); 
}

