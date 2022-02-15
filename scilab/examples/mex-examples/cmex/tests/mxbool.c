#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
    int      c, num_out=1, num_in=2;
    const int dims[]={2,2}; 
    double  *start_of_pr;
    mxArray *array_ptr, *output_array[2], *input_array[2];
    int *loci;

    array_ptr = mxCreateDoubleMatrix(dims[0], dims[1], mxREAL);
    
    /* Create a row of ones followed by a row of zeros, and so on until
       the array is completely striped. */ 
    start_of_pr = mxGetPr(array_ptr);
    for (c = 0; c < 4; c+=2)
      *(start_of_pr + c) = 1;

    /* Set the logical flag. */ 
    mxSetLogical(array_ptr);
    loci=RawHeader(array_ptr);
    plhs[0]=array_ptr;
}



