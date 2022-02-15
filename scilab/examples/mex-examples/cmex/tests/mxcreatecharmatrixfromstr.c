#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
#define ROWS 3
 static const char  *Shake[ROWS] = {"To be or not to be.",
                                    "Aye.  There's the rub.",
                                    "Out, out, damn spot."};
 mxArray    *array_ptr;
 int rows, columns;
 
 /* Create a 2-Dimensional string mxArray initialized to Shake. */
   array_ptr = mxCreateCharMatrixFromStrings(ROWS, Shake);

   rows = mxGetM(array_ptr);
   columns = mxGetN(array_ptr);
   mexPrintf("Rows = %d; Columns = %d\n", rows, columns);
 
 /* Place the string array in the MATLAB workspace, then invoke
    a MATLAB string manipulation function on it. */ 
   plhs[0]=array_ptr;
}
