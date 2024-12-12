#include "mex.h"

#define NUM_OF_FIB_NUMBERS 1000
double  fib[NUM_OF_FIB_NUMBERS]; 

double
is_it_a_fib(double value)
{
    int  left, right, guess;

    /* Data in fib is sorted; do a binary search. */ 
    left = 0;
    right = NUM_OF_FIB_NUMBERS; 
    guess = (left + right) / 2;
    while (1)  { 
      if (left >= (right-1))
        return 0; /* value is not a Fibonacci number. */ 
      else if (value > fib[guess])  {
	  left = guess;
	  guess = (guess + right) / 2; 
      }        
      else if (value < fib[guess]) {
	  right = guess;
	  guess = (left + guess) / 2;
      }
      else if (value == fib[guess])
        return 1; /* Yes, value is a Fibonacci number. */
      mexPrintf("%d %d %d %g\n", left, right, guess, value);
    }
}


void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
    const int  *dims; 
    int       ndim;
    double   *input_pr, *output_pr;  
    mxArray  *array_ptr, *output_array_ptr, *input_array_ptr;
    int       c, i, length;
    
    /* Get the dimensions of the input mxArray. */ 
    dims = mxGetDimensions(prhs[0]);
    ndim = mxGetNumberOfDimensions(prhs[0]);
   
    /* Build a results mxArray having the same dimensions as prhs[0]. */
    output_array_ptr = mxCreateNumericArray(ndim, dims, 
                                           mxDOUBLE_CLASS, mxREAL); 
    
    /* Generate an array seeded to the first 1000 fibonacci numbers. */ 
    fib[0]=1;
    fib[1]=1;
    for (c = 2; c<1000; c++)
      fib[c] = fib[c-1] + fib[c-2];
    
    /* Which members of the input mxArray are Fibonacci numbers? */
    input_pr = mxGetPr(prhs[0]); 
    output_pr = mxGetPr(output_array_ptr);
    length = mxGetN(prhs[0]);
    for (i=0; i<length; i++)  {
	output_pr[i] = is_it_a_fib(input_pr[i]); 
	printf("%g\n", input_pr[i]);
    }
    
    /* Set the logical flag. */ 
    mxSetLogical(output_array_ptr);
    plhs[0]=output_array_ptr;
}
