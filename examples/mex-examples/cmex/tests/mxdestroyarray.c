#include "mex.h"
#include <string.h>

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int      rows=2, cols=4; 
 double   pr_data[] = {5.2, 7.9, 1.3, 4.2, 6.7, 5.9, 1.9, 9.4};
 double   pi_data[] = {3.4, 6.5, 2.2, 9.1, 8.3, 4.7, 2.5, 7.5};
 mxArray *array_ptr;
 double *pr;
 double *pi;

 /* Create a 2-by-4 populated complex matrix. */ 
   array_ptr = mxCreateDoubleMatrix(rows, cols, mxCOMPLEX);
   pr=mxGetPr(array_ptr);
   pi=mxGetPi(array_ptr);
   memcpy(pr, pr_data, rows*cols*sizeof(double));
   memcpy(pi, pi_data, rows*cols*sizeof(double));
 /* When finished using the array, deallocate its space. */
   nlhs=1;plhs[0]=array_ptr;
   mxDestroyArray(array_ptr);
}
