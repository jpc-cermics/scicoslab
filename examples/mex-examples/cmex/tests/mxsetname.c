/* $Revision: 1.2 $ */
#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
/* BEGIN */
 mxArray   *array_ptr;

 /* Create a 5-by-7 real array. */ 
   array_ptr = mxCreateDoubleMatrix(5, 7, mxREAL);

 /* Name the array "Grapes" */
   mxSetName(array_ptr, "Grapes");

   /* PONGO */
/* END */
   mexPutArray(array_ptr, "caller");
   mexEvalString("Banana = Grapes");
}
