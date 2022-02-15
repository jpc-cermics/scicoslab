#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 mxArray    *field_array_ptr;

    if (mxIsStruct(prhs[0])) {
        
	field_array_ptr = mxGetFieldByNumber(prhs[0], (int) mxGetScalar(prhs[1]), (int) mxGetScalar(prhs[2]));
	plhs[0]=field_array_ptr;
    }
    else
      mexErrMsgTxt("You must specify a structure array.");
}

