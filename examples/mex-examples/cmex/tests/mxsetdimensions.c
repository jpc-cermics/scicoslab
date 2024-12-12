/* $Revision: 1.5 $ */
#include <string.h>
#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
#define ROWS 3
#define COLS 2
#define TOTAL_ELEMENTS (ROWS * COLS)

#define NEW_PAGES 4
#define NEW_ROWS  3
#define NEW_COLS  2
#define NEW_NDIMS 3
#define TOTAL_NEW_ELEMENTS (NEW_PAGES * NEW_ROWS * NEW_COLS)
 
  mxArray *array_ptr;
  static double real_data[] = {5.2, 7.8, 4.3, 9.3, 8.2, 7.1};
  double *start_of_new_pr, *start_of_old_pr;
  int new_dims[3]={NEW_ROWS, NEW_COLS, NEW_PAGES};
  
  /* Create a 3-by-2 array named "Apricot" */
  array_ptr = mxCreateDoubleMatrix(ROWS,COLS,mxCOMPLEX); 
  memcpy(mxGetPr(array_ptr), real_data, TOTAL_ELEMENTS*sizeof(double));
  mxSetPi(array_ptr, NULL);
  mxSetName(array_ptr, "Apricots");
  
  mexPutArray(array_ptr, "caller");
  mexEvalString("B = Apricots");
  
  /* Change the dimensions of "Apricots" from 3-by-2 to 4-by-3-by-2. */
  mxSetDimensions(array_ptr, new_dims, NEW_NDIMS);
  
  /* Allocate space to hold 24 data elements. */ 
  start_of_new_pr = mxCalloc(TOTAL_NEW_ELEMENTS, sizeof(double));
  
  /* Copy the old real_data to the beginning of the new section. */ 
  start_of_old_pr = mxGetPr(array_ptr);
  memcpy(start_of_new_pr, start_of_old_pr, TOTAL_ELEMENTS*sizeof(double)); 
  
  /* Deallocate the space held by the old pr. */
  mxFree(start_of_old_pr);
  
  /* Associate the new data section with the array_ptr. */
  mxSetPr(array_ptr, start_of_new_pr); 
  
  mexPutArray(array_ptr, "caller");
  mexEvalString("C = Apricots");

  /* Deallocate the space held by the new pr. */
  mxFree(start_of_new_pr);
}
