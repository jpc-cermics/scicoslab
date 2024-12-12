#include "mex.h"
/*  mxcalloc("My string") */
   
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 char *buf;
 int   buflen;
 int   status;

   if (mxIsChar(prhs[0]))  {
   /* Find out how long the input string array is. */
     buflen = mxGetN(prhs[0])+1;
  
   /* Allocate enough memory to hold the converted string. */ 
     buf = mxCalloc(buflen, sizeof(char));
  
   /* Copy the string data into buf. */ 
     status = mxGetString(prhs[0], buf, buflen); 
     mexPrintf("The returned string is %s\n", buf);
 /* When finished using the string, deallocate it. */
     mxFree(buf);
   }
   else
     mexErrMsgTxt("Input argument must be a string.");
}
