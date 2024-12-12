#include "mex.h"
/*   X(2,2,2)=222; setfield(2,int32(getfield(2,X)),X); 
 *   mxcalcsinglesubscript2(X)           */
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int nsubs = 3;
 int subscript_array[] = {1, 1, 1};
 int index;
 double *start_of_pr, value;

    index = mxCalcSingleSubscript(prhs[0], nsubs, subscript_array); 
    start_of_pr = (double *)mxGetPr(prhs[0]);
    mexPrintf("At index = %d\n", index);
    value = *(start_of_pr + index);
    mexPrintf("value = %g\n", value);
}

