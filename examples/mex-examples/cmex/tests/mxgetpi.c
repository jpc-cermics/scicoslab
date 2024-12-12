#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 double *imag_data_ptr, imag_value;
 int     nsubs=3, subs[]={3, 1, 2}, index;
  
 /* The input array must be mxDOUBLE_CLASS. */
   if (mxIsDouble(prhs[0]))  { 
     /* Get starting address of imaginary data in input array. */
       imag_data_ptr = (double *)mxGetPi(prhs[0]);
     
     /* Get index to {3, 1, 2}. */  
       index = mxCalcSingleSubscript(prhs[0], nsubs, subs);
       printf("index = %i \n", index);
     /* Get the imaginary component at {3, 1, 2} */
       imag_value = *(imag_data_ptr + index); 
       mexPrintf("%g\n", imag_value);
   } 
   else
      mexErrMsgTxt("First argument must be a double array.");
}
/*END*/
