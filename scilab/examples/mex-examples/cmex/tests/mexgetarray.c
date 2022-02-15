#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 mxArray  *array_ptr;
 double   *pr;
 int       num_elements, c;
 const char     *n;
 
 /* Get variable "Tangerines"  */ 
   array_ptr = mexGetArray( "Tangerines", "base");
   if (array_ptr == NULL)
     mexErrMsgTxt("Could not get Tangerines");

 /* Manipulate Tangerine's real data. */ 
   num_elements = mxGetM(array_ptr) * mxGetN(array_ptr);
   pr = mxGetPr(array_ptr);
   pr++; 
   for (c=2; c<num_elements; c++)  {
      *pr = *(pr-1) + *(pr+1);
      pr++;
   } 
   pr = mxGetPr(array_ptr);
   for (c=0; c<num_elements; c++)
      printf("%g  ", pr[c]);
   printf("\n");

   plhs[1]=array_ptr;
   plhs[0]=prhs[0];
   plhs[2]=prhs[1];
}

