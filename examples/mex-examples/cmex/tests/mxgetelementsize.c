#include "mex.h"
#include <string.h>

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int bytes_per_element, total_elements;
 void  *pr, *mycopy;
 
  /* Get the characteristics of the input mxArray. */
    bytes_per_element = mxGetElementSize(prhs[0]);
    total_elements = mxGetM(prhs[0]) * mxGetN(prhs[0]);
    pr = mxGetPr(prhs[0]);

  /* Allocate enough heap to hold a copy of the real elements of 
     the input mxArray.  Then copy them. */
    mycopy = mxCalloc(total_elements, bytes_per_element);
    memcpy(mycopy, pr, bytes_per_element * total_elements);  

    mexPrintf("Element size is %d.\n", bytes_per_element);

}
