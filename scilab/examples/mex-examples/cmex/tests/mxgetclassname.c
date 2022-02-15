#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 const char   *class_of_array;

    class_of_array = mxGetClassName(prhs[0]);
    mexPrintf("This matrix has is %s class.\n", class_of_array);
}
