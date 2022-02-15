#include "mex.h"
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 if (mxIsCell(prhs[0])) {
   /* ... Yes, it is a cell array. */
   mexPrintf("It is a cell \n");
 }
 else /* No, this is not a cell array. */ 
   mexErrMsgTxt("You must specify a cell array.");
}

