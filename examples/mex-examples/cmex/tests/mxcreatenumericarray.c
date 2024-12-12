#include "mex.h"
#include <string.h>

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
#define  FIRST_DIM  2
#define  SECOND_DIM 3
#define  THIRD_DIM  2
#define  TOTAL_ELEMENTS (FIRST_DIM * SECOND_DIM * THIRD_DIM)
 int      ndim = 3, dims[3] = {FIRST_DIM, SECOND_DIM, THIRD_DIM};
 unsigned char  real_data[] = {9, 7, 5, 2, 6, 3, 4, 8, 2, 1, 10, 5};
 unsigned char *start_of_pr;
 unsigned char *start_of_pi;
 mxArray       *array_ptr;
 size_t   bytes_to_copy;

 /* Create a 2-by-3-by-2 array of unsigned 8-bit integers. */ 
   array_ptr = mxCreateNumericArray(ndim, dims, mxUINT8_CLASS, 
                                     mxCOMPLEX);
   if (array_ptr == NULL)
     mexErrMsgTxt("Could not create mxArray.\n");

 /* Populate the real part of the created array. */ 
   start_of_pr = (unsigned char *)mxGetPr(array_ptr);
   bytes_to_copy = TOTAL_ELEMENTS * mxGetElementSize(array_ptr);
   memcpy(start_of_pr, real_data, bytes_to_copy);

 /* Populate the imaginary part of the created array. */ 
   start_of_pi = (unsigned char *)mxGetPi(array_ptr);
   memcpy(start_of_pi, real_data, bytes_to_copy);
  nlhs=1;
  plhs[0] = array_ptr;
}
