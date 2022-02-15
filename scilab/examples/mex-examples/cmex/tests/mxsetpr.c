#include "mex.h"
#include <math.h>
#include <string.h>

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
  mxArray  *array_ptr;
  mxArray *input;
  double    start_pr[6] = {3.2, 4.6, 5.1, 6.8, 7.3, 8.1};
  double   *start_of_real_data, *next_data;
  int       c;

 /* Create a 2-by-3 real-only array of double's. */ 
   array_ptr = mxCreateDoubleMatrix(2,3,mxCOMPLEX);
   memcpy(mxGetPr(array_ptr), start_pr, 6*sizeof(double));
   start_of_real_data = (double *) mxCalloc(6, mxGetElementSize(array_ptr)); 

 /* Place 8 values in the newly allocated memory. */
   next_data = start_of_real_data;
   for (c=14; c<20; c++) 
   *next_data++ = sqrt(c);
   mxSetPr(array_ptr, start_of_real_data);
   plhs[0]=array_ptr;
}
