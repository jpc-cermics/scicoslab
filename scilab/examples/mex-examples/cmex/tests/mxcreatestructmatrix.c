#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int      rows=1, cols=1;
 int      number_of_fields=4; 
 const char *fieldnames[] = {"pressure","wind speed",
                             "wind direction", "dewpoint"};
 mxArray  *struct_array_ptr;
 
 /* Create a rows-by-cols structure mxArray. */ 
   struct_array_ptr = mxCreateStructMatrix(rows, cols, number_of_fields, 
                                    fieldnames);

 /* Populate the structure mxArray with data. */
   if (struct_array_ptr == NULL)
     mexErrMsgTxt("Could not create structure mxArray\n");
  nlhs=1;
  plhs[0] = struct_array_ptr;
}
