#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 double    pr[10];
 mxArray  *array_ptr;
 int       c; 
 int       status;

 /* Generate the first 10 Fibonacci numbers. */ 
   pr[0]=1; pr[1]=1; 
   for (c=2; c<10; c++) 
      pr[c] = pr[c-1] + pr[c-2]; 

 /* Create an mxArray named Fibs seeded to pr. */
   array_ptr = mxCreateDoubleMatrix(1,10,mxREAL);
   mxSetPr(array_ptr, pr);
 /* Put "Fibs" into the MATLAB workspace. */
   status = mexPutVariable("base",  "Fibs", array_ptr);
   printf("status = %d\n", status);
   plhs[0]=array_ptr;
}
/* END */
