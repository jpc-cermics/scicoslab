#include "mex.h"
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int     number_of_fields; 
  
   if (mxIsStruct(prhs[0]))  { 
     /* Get number of fields in the input structure mxArray. */ 
       number_of_fields = mxGetNumberOfFields(prhs[0]);
       mexPrintf("This structure has %d fields.\n", number_of_fields);
   }
   else
       mexErrMsgTxt("You must specify a structure"); 
}

