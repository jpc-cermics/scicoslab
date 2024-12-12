#include "mex.h"
#include <string.h>
 /*   mxcreatesparse()  */
void
mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
#define NZMAX 6
#define ROWS  7
#define COLS  3
 int            rows=ROWS, cols=COLS;
 static double  static_pr_data[NZMAX] = {1, 2, 3, 4, 5, 6};
 static int     static_ir_data[NZMAX] = {1, 4, 2, 1, 4, 5};
 static int     static_jc_data[COLS+1] = {0, 2, 3, 6};
 double        *start_of_pr;
 int           *start_of_ir, *start_of_jc;
 mxArray       *array_ptr;

 /* Create a sparse array */    
   array_ptr = mxCreateSparse(rows, cols, NZMAX, mxREAL); 

 /* Place pr data into the newly created sparse array. */ 
   start_of_pr = (double *)mxGetPr(array_ptr); 
   memcpy(start_of_pr, static_pr_data, NZMAX*sizeof(double));

 /* Place ir data into the newly created sparse array. */ 
   start_of_ir = (int *)mxGetIr(array_ptr); 
   memcpy(start_of_ir, static_ir_data, NZMAX*sizeof(int));

 /* Place jc data into the newly created sparse array. */ 
   start_of_jc = (int *)mxGetJc(array_ptr); 
   memcpy(start_of_jc, static_jc_data, (COLS+1)*sizeof(int));
   plhs[0] = array_ptr;
}
