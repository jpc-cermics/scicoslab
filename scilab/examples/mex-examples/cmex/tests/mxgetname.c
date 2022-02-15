/* $Revision: 1.3 $ */
#include "mex.h"

/* BEGIN */
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 const char *array_name; 

    array_name = mxGetName(prhs[0]); 
    if (*array_name == '\0') 
      mexPrintf("This mxArray is unnamed.\n");
    else
      mexPrintf("The name of this mxArray is %s.\n", array_name);
}
/* END */
