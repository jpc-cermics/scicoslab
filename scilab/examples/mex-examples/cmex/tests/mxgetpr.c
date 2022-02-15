#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int    c, total_num_of_elements; 
 double *real_data_ptr;
  
   if (mxIsDouble(prhs[0]))  { 
     /* Get starting address of real data in input array. */
       real_data_ptr = (double *)mxGetPr(prhs[0]);
     /* Using pointer auto-increment, display every element in 
        the array. */
       total_num_of_elements = mxGetM(prhs[0]) * mxGetN(prhs[0]);
     
     /* Display the contents of every real value. */
       for (c = 0; c < total_num_of_elements; c++)
          mexPrintf("%g\n", *real_data_ptr++);
   plhs[0]=prhs[0];
   }
   else
      mexErrMsgTxt("First argument must be a double array.");
}

