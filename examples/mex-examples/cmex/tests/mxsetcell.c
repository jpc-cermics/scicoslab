#include <string.h>
#include "mex.h"

void
modify_first_cell(mxArray  *cell_array_ptr, mxArray  *new_value)
{
 int       index_of_first_cell=0;
 mxArray  *old_value;

 /* Get pointer to old cell. */
   old_value = mxGetCell(cell_array_ptr, index_of_first_cell);

 /* Free the memory that the old_value was using. */ 
   mxDestroyArray(old_value);

 /* Assign the new value to the first cell. */
  mxSetCell(cell_array_ptr, index_of_first_cell, new_value); 
}

void
mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
 int      ndim=2, dims[]={2, 2}; 
 int      index, nsubs=2, subs[2];
 double   real_pr[] = {5.23, 7.45, 8.17, 9.79};
 double   *pr;
 mxArray *cell_array_ptr, *string_array_ptr, *vector_ptr, *new_first_value;

 /* Create a 2-by-2 cell array. */
   cell_array_ptr = mxCreateCellArray(ndim, dims);
 /* Create a string array. */ 
   string_array_ptr = mxCreateString("Hello friends.");
 /* Place the string array into cell element (1,1). */
   subs[0]=0; subs[1]=0;
   index = mxCalcSingleSubscript(cell_array_ptr, nsubs, subs); 
   mxSetCell(cell_array_ptr, index, string_array_ptr);

   /* Create a 1-by-4 vector array of doubles. */ 
   vector_ptr = mxCreateDoubleMatrix(1,4,mxCOMPLEX);
   pr=mxGetPr(vector_ptr);
   memcpy(pr, real_pr, 4*sizeof(double));
   /* Place the vector array into cell element (2,2). */
   subs[0]=1; subs[1]=1;
   index = mxCalcSingleSubscript(cell_array_ptr, nsubs, subs); 
   mxSetCell(cell_array_ptr, index, vector_ptr);

   new_first_value = mxCreateString("Here is another string to examine.");
   modify_first_cell(cell_array_ptr, new_first_value); 

 /* Leave cell array elements (1,2) and (2,1) uninitialized. */ 

   plhs[0] = cell_array_ptr;

}
