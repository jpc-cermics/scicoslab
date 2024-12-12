#include "mex.h"
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 double interest_rate, starting_principal; 

      interest_rate = mxGetScalar(prhs[0]);
      starting_principal = mxGetScalar(prhs[1]);

      mexPrintf("Interest Rate: %g\n", interest_rate);
      mexPrintf("Starting Principal: %g\n", starting_principal);
}
