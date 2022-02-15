#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 static double real_data[] = {5.2, 7.8, 4.3, 9.3, 8.2, 7.1};
 int old_rows  = 3, old_cols  = 2;
 int new_rows  = 6, new_cols  = 1;
 mxArray *array_ptr;
 
    array_ptr = mxCreateDoubleMatrix(0,0,mxCOMPLEX); 
    mxSetM(array_ptr, old_rows);
    mxSetN(array_ptr, old_cols);
    mxSetPr(array_ptr, real_data);
    mxSetPi(array_ptr, NULL);
    mxSetM(array_ptr, new_rows);
    mxSetN(array_ptr, new_cols);
    plhs[0]=array_ptr;
}
