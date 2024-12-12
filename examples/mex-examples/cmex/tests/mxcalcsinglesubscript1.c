#include "mex.h"
/*  A(3,4)=34; mxcalcsinglesubscript1(A)     */
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int     nsubs = 2;
 int     subs[] = {2, 3};
 double *start_of_real_data;
 int     index;
 double  value;

 /* Find the index of location (2, 3).  
    Note that (2,3) corresponds to (3,4) in MATLAB. */ 
 index = mxCalcSingleSubscript(prhs[0], nsubs, subs);

 /* Get the start of the real data in the array. */
   if (mxIsDouble(prhs[0]))  {
     start_of_real_data = (double *)mxGetPr(prhs[0]);

   /* Get the address for location (2,3), then dereference it, and
      print it. */
     value = *(start_of_real_data + index);
     mexPrintf("The value at  (%d,%d) is %g\n", 
                subs[0]+1, subs[1]+1, value);
   }
   else
     mexErrMsgTxt("Input array must be a double.");
}

