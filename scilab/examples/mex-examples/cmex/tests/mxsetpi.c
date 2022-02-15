#include "mex.h"
#include <math.h>
#include <string.h>

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
  mxArray  *array_ptr;
  double    start_pr[5] = {3.2, 4.6, 5.1, 6.8, 7.3};
  double    start_pi[5] = {4.5, 4.2, 4.4, 4.8, 4.6};
  double   *new_heap_pr, *new_heap_pi; 

 /* Create a 1-by-5 complex array of double's. */ 
   array_ptr = mxCreateDoubleMatrix(1,5,mxCOMPLEX);
   memcpy(mxGetPr(array_ptr), start_pr, 5*sizeof(double));
   memcpy(mxGetPi(array_ptr), start_pi, 5*sizeof(double));
   /* mxSetName(array_ptr, "Apricots");
   mexPutArray(array_ptr, "caller");
   mexEvalString("Bananas = Apricots"); */

 /* First, allocate heap to hold 6 complex elements. */ 
   new_heap_pr = (double *)mxCalloc(6, sizeof(double)); 
   new_heap_pi = (double *)mxCalloc(6, sizeof(double)); 

 /* Next, copy the old 5 complex elements to a new section. */
   memcpy(new_heap_pr, start_pr, 5*sizeof(double));
   memcpy(new_heap_pi, start_pi, 5*sizeof(double));
 
 /* Next, assign the 6th complex element. */
   new_heap_pr[5] = 8.9;
   new_heap_pi[5] = 4.7;
 
 /* Next, free the heap required to hold the old pr and pi. */ 
   mxFree(mxGetPr(array_ptr));
   mxFree(mxGetPi(array_ptr));

 /* Now, change Apricot's dimensions to 1-by-6. */ 
   mxSetN(array_ptr, 6);
 
 /* Finally, associate the new numbers with Apricots. */
   mxSetPr(array_ptr, new_heap_pr);
   mxSetPi(array_ptr, new_heap_pi); 

   plhs[0]=array_ptr;
}
