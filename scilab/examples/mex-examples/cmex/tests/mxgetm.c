#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int rows;
    rows = mxGetM(prhs[0]);
    if (rows != 1)
      mexErrMsgTxt("First input array must be a vector."); 
    else
      mexPrintf("This is a vector.\n");
}
