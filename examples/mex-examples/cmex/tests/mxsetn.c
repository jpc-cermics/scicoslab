#include "mex.h"
#include <string.h>

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{

#define COLS_IN_OLD_ARRAY 3
#define ROWS_IN_OLD_ARRAY 3
#define ROWS_IN_NEW_ARRAY 4
  mxArray  *array_ptr;
  double    old_pr[9] = {10,12,13,14,17,18,20,22,23};
  double   *dest, *src, *new_heap_pr;
  int       col;
  int ppp; int *header;

 /* Create a 3-by-3 real-only mxArray of double's. */ 
   array_ptr = mxCreateDoubleMatrix(3,3,0);
   memcpy(mxGetPr(array_ptr), old_pr, 9*sizeof(double));
   mxSetM(array_ptr, 4);
   mxSetN(array_ptr, 4);
   new_heap_pr = (double *)mxCalloc(16, sizeof(double)); 
 /* Next, copy the original 9 elements. */ 
   for (col=0; col<COLS_IN_OLD_ARRAY; col++)  {
      dest = new_heap_pr + (ROWS_IN_NEW_ARRAY * col);
      src  = &old_pr[ROWS_IN_OLD_ARRAY * col];
      memcpy(dest, src, ROWS_IN_OLD_ARRAY * sizeof(double));
   }
   mxSetPr(array_ptr, new_heap_pr); 
   header = RawHeader(array_ptr);
   /*   header = Header(array_ptr); */
   plhs[0] = array_ptr;
   return;

}

