#include "mex.h"
/*    deff("z=AND(x,y)","z=x&y")
 *    X=rand(10,10); mxclearlogical(X)   
 *     > First row = T , 2-10 rows = F */
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
    int      c, num_out=1, num_in=2;
    const int dims[]={10,10}; 
    double  *start_of_pr;
    mxArray *array_ptr, *output_array[2], *input_array[2];

    /* Create a 10-by-10 array of doubles. */ 
    array_ptr = mxCreateDoubleMatrix(dims[0], dims[1], mxREAL);
    
    /* Create a row of ones followed by a row of zeros, and so on until
       the array is completely striped. */ 
    start_of_pr = mxGetPr(array_ptr);
    for (c = 0; c < 100; c+=2)
      *(start_of_pr + c) = 1;

    /* Set the logical flag. */ 
    mxSetLogical(array_ptr);

    /* Do a Boolean operation on the data. */
    num_out = 1;
    num_in = 2;
    input_array[0] = (mxArray *)prhs[0]; 
    input_array[1] = array_ptr; 
    /* mexCallMATLAB(num_out, output_array, num_in, input_array, "&"); */
    mexCallMATLAB(num_out, output_array, num_in, input_array, "AND");
    /* Equivalent to disp(answer) */ 
    plhs[0]=output_array[0];
    return
    num_out = 0;
    num_in = 1;
    input_array[0] = output_array[0];
    mexCallMATLAB(num_out, output_array, num_in, input_array, "disp");
}



