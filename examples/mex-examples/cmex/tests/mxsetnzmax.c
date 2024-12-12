/* $Revision: 1.3 $ */
#include "mex.h"
#include <string.h>
   
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int            starting_nzmax=4, rows=5, cols=2, new_nzmax=4;
 static double  static_pr_data[] = {5.8, 6.2, 5.9, 6.1};
 static int     static_ir_data[] = {0, 1, 1, 2};
 static int     static_jc_data[] = {0, 2, 4};
 double        *start_of_pr, *new_pr_ptr;
 int           *start_of_ir, *start_of_jc, *new_ir_ptr;
 mxArray       *array_ptr;
 mxArray *mxT, *mxT1;
 double *Pr;
 int number, size;
 int *head, *Jc, *Ir;
 /* Create a sparse array and name it "Sparrow". */    
 
   array_ptr = mxCreateSparse(rows, cols, starting_nzmax, mxREAL); 
   numberandsize(array_ptr, &number, &size);
   printf("size = %i\n", size);

 /* Place pr data into Sparrow. */ 
   start_of_pr = (double *)mxGetPr(array_ptr); 
   memcpy(start_of_pr, static_pr_data, sizeof(static_pr_data));

 /* Place ir data into Sparrow. */ 
   start_of_ir = (int *)mxGetIr(array_ptr); 
   memcpy(start_of_ir, static_ir_data, sizeof(static_ir_data));

 /* Place jc data into Sparrow. */ 
   start_of_jc = (int *)mxGetJc(array_ptr); 
   memcpy(start_of_jc, static_jc_data, sizeof(static_jc_data)); 
 /* Decrease the size of nzmax. */ 
   head = RawHeader(array_ptr);
   printf("head %i %i %i %i %i %i \n", head[0],head[1],head[2],head[3],head[4], head[5]);

   mxSetNzmax(array_ptr, new_nzmax);

   head = RawHeader(array_ptr);
   printf("head %i %i %i %i %i %i \n", head[0],head[1],head[2],head[3],head[4], head[5]);
   Jc = mxGetJc(array_ptr);
   printf("Jc %i %i %i %i %i %i \n", Jc[0],Jc[1],Jc[2],Jc[3],Jc[4], Jc[5]);
   Ir = mxGetIr(array_ptr);
   printf("Ir %i %i %i %i  \n", Ir[0],Ir[1],Ir[2],Ir[3]);
   Pr = mxGetPr(array_ptr);
   printf("Pr %f %f %f %f  \n", Pr[0],Pr[1],Pr[2],Pr[3]);

 /* Adjust ir accordingly. */
   new_ir_ptr = mxCalloc(new_nzmax, sizeof(double));  
   memcpy(new_ir_ptr, mxGetIr(array_ptr), new_nzmax*sizeof(double));
   mxFree(mxGetIr(array_ptr));
   mxSetIr(array_ptr, new_ir_ptr);  
   Ir = mxGetIr(array_ptr);
   printf("Ir %i %i %i %i  \n", Ir[0],Ir[1],Ir[2],Ir[3]);
 
 /* Adjust pr accordingly. */
   new_pr_ptr = mxCalloc(new_nzmax, sizeof(double));  
   memcpy(new_pr_ptr, mxGetPr(array_ptr), new_nzmax*sizeof(double));
   mxFree(mxGetPr(array_ptr));
   mxSetPr(array_ptr, new_pr_ptr); 
   Pr = mxGetPr(array_ptr);
   printf("Pr %f %f %f %f  \n", Pr[0],Pr[1],Pr[2],Pr[3]);
   plhs[0]= array_ptr;
}
