#include "mex.h"
void mexFunction(nlhs, plhs, nrhs, prhs)
     int nlhs, nrhs;
     mxArray *plhs[]; mxArray *prhs[];
{
  int *dims = mxGetDimensions(prhs[0]);
  sciprint("%d %d %d\n",dims[0],dims[1],dims[2]);
}
