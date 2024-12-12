#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 if (mxIsChar(prhs[0])) {
   /* ... Yes, it is a string mxArray. */  
 }
 else /* No, this is not a string array. */ 
   mexErrMsgTxt("You must specify a string array");
}

