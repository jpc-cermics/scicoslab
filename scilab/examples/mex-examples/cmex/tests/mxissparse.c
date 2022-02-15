#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
   if (mxIsSparse(prhs[0])) { 
     /* Yes, this is a sparse mxArray. */
     printf("Yep.\n");
   }
   else
     mexErrMsgTxt("First argument must be a sparse array.");
}
