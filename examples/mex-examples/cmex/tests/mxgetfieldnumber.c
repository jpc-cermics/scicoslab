#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
  int field_num, buflen, success; 
  char *buf;
  mxArray *output;

  if (mxIsStruct(prhs[0]) && mxIsChar(prhs[1])) {
    /* get the field name from plhs[1] */
    buflen = (mxGetM(prhs[1])*mxGetN(prhs[1])) + 1;
    buf = mxCalloc(buflen, sizeof(char));
    success = mxGetString(prhs[1], buf, buflen);
    if (success==0) {
      field_num=mxGetFieldNumber(prhs[0], buf);
      if (field_num>=0) {
	/* return the field number in plhs */
	output = mxCreateDoubleMatrix(1,1,mxREAL);
	*(mxGetPr(output)) = field_num;
	plhs[0]=output;
      }
    }
  }
  else
    mexErrMsgTxt("You must specify a structure array and a field name.");
}





