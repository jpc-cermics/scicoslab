#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int rows, cols, total_elements;

    rows = mxGetM(prhs[0]);
    cols = mxGetN(prhs[0]);
    total_elements = rows * cols; 
    printf("This matrix has %d elements.\n", total_elements);
}

