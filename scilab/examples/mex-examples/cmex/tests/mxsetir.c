/* $Revision: 1.3 $ */
#include "mex.h"
#include <string.h>

void
mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
/*BEGIN*/
#define NZMAX 4
#define ROWS  4
#define COLS  2
 int            rows=ROWS, cols=COLS;
 mxArray       *ptr_array; /* Pointer to created sparse array. */
 static double  static_pr_data[NZMAX] = {5.8, 6.2, 5.9, 6.1};
 static int     static_ir_data[NZMAX] = {0, 2, 1, 3};
 static int     static_jc_data[COLS+1] = {0, 2, 4};
 double        *start_of_pr;
 int           *start_of_ir, *start_of_jc;
 mxArray       *array_ptr;

 /* Create a sparse array and name it "Sparrow". */    
   array_ptr = mxCreateSparse(rows, cols, NZMAX, mxREAL); 

 /* Place pr data into the newly created sparse array. */ 
   start_of_pr = (double *)mxGetPr(array_ptr); 
   memcpy(start_of_pr, static_pr_data, NZMAX*sizeof(double));
 
 /* Place ir data into the newly created sparse array. */ 
    start_of_ir = (int *)mxGetIr(array_ptr); 
    memcpy(start_of_ir, static_ir_data, NZMAX*sizeof(int));

 /* Place jc data into the newly created sparse array. */ 
    start_of_jc = (int *)mxGetJc(array_ptr); 
    memcpy(start_of_jc, static_jc_data, 3*sizeof(int));

   plhs[0]=array_ptr;

  mxDestroyArray(array_ptr);

}

