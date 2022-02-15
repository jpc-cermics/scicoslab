#include "mex.h"

void
mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
 int      ndim=2, dims[]={2, 2}; 
 int      index, nsubs=2, subs[2];
 double   *real_pr;
 mxArray *cell_array_ptr, *string_array_ptr, *vector_ptr;
 int * lociT;
 /* Create a 2-by-2 cell array. */
   cell_array_ptr = mxCreateCellArray(ndim, dims);

 /* Create a string array. */ 
   string_array_ptr = mxCreateString("Hello friends.");
 /* Place the string array into cell element (1,1). */
   subs[0]=0; subs[1]=0;
   index = mxCalcSingleSubscript(cell_array_ptr, nsubs, subs); 
   mxSetCell(cell_array_ptr, index, string_array_ptr);

 /* Create a 1-by-4 vector array of doubles. */ 
   vector_ptr = mxCreateDoubleMatrix(1,4,mxREAL);
   mxSetM(vector_ptr, 2);
   mxSetN(vector_ptr, 2);
   real_pr=mxCalloc(4, sizeof(double));
   real_pr[0] = 5.23;
   real_pr[1] = 7.45;
   real_pr[2] = 8.17;
   real_pr[3] = 9.79;
   mxSetPr(vector_ptr, real_pr);
   
 /* Place the vector array into cell element (2,2). */
   subs[0]=1; subs[1]=1;
   index = mxCalcSingleSubscript(cell_array_ptr, nsubs, subs);
   mxSetCell(cell_array_ptr, index, vector_ptr);
 /* Leave cell array elements (1,2) and (2,1) uninitialized. */ 
   plhs[0]=cell_array_ptr;
}
