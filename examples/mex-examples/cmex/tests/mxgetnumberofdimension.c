#include "mex.h"
void
mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
 int *dims;
 int  number_of_dimensions, c; 

 /* Look at the number of dimensions in the input mxArray. */
 number_of_dimensions = mxGetNumberOfDimensions(prhs[0]); 
 
 /* Create a dimensions array having the same number of dimensions
  * as the input mxArray.  Arbitrarily make the length of each
  * dimension be 2.
  */
 dims = mxCalloc(number_of_dimensions, sizeof(int));
 for (c=0; c<number_of_dimensions; c++)
   dims[c]=2;
 
 /* Create an mxArray of signed 16-bit integers. */
 plhs[0]=mxCreateNumericArray(number_of_dimensions, dims,
                              mxINT16_CLASS, mxREAL);
}
