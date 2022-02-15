#include "mex.h"
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int    c, total_num_of_elements; 
 double *real_data_ptr;

 /* Get starting address of real data in input array. */
   if (!mxIsComplex(prhs[0]))
     real_data_ptr = mxGetPr(prhs[0]);

 /* Using pointer auto-increment, Iterate through element in 
    the array. */
   total_num_of_elements = mxGetM(prhs[0]) * mxGetN(prhs[0]);
   for (c = 0; c < total_num_of_elements; c++)
      printf("%g\n", *real_data_ptr++);
}

