#include "mex.h"
   
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 double dividend, divisor, quotient; 
 bool   boo;

   boo = mxIsInf(mxGetNaN());
   mexPrintf("%d\n", boo);

   boo = mxIsInf((double)7);
   mexPrintf("%d\n", boo);
    
   boo = mxIsInf(mxGetInf());
   mexPrintf("%d\n", boo);
}
