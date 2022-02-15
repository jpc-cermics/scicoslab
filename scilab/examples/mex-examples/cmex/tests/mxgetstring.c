#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 char *buf;
 int   buflen;
 int   status;

 /* Find out how long the input string array is. */
   buflen = (mxGetM(prhs[0]) * mxGetN(prhs[0])) + 1;

 /* Allocate enough memory to hold the converted string. */ 
   buf = mxCalloc(buflen, sizeof(char));
   if (buf == NULL)
     mexErrMsgTxt("Not enough heap space to hold converted string.");

 /* Copy the string data from prhs[0] and place it into buf. */ 
   status = mxGetString(prhs[0], buf, buflen); 
   if (status == 0)
     mexPrintf("The converted string is \n%s.\n", buf);
   else
     mexErrMsgTxt("Could not convert string data.");
}

