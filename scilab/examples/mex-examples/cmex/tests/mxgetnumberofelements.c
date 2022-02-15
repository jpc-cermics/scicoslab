#include "mex.h"
   
void
mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
 int length; 
 length = mxGetNumberOfElements(prhs[0]);
 mexPrintf("Length is %d\n", length);
}
