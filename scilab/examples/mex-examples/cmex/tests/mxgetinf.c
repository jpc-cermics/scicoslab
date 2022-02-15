#include "mex.h"
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 double infinity;
 infinity = mxGetInf();
 mexPrintf("Infinity on this system is %g\n", infinity); 
}
