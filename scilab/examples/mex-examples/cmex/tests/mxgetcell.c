#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
    int       nsubs=2, subs[]={0, 1}, index, buflen, status;
    mxArray  *cell_element_ptr;
    char     *buf;
    
    /* Is the first input argument a cell mxArray. */
    if (mxIsCell(prhs[0])) {
	
	/* Get the cell at (1,2). */
	index = mxCalcSingleSubscript(prhs[0], nsubs, subs); 
	cell_element_ptr = mxGetCell(prhs[0], index);
#if 0
	/* If the cell at (1,2) holds a string, print the string. */ 
	if ((cell_element_ptr!=NULL) && (mxIsChar(cell_element_ptr)))  {
	    /* Find out how long the input string array is. */
	    buflen = (mxGetM(cell_element_ptr) * 
		      mxGetN(cell_element_ptr)) + 1;
	    
	    /* Allocate enough memory to hold the converted string. */ 
	    buf = mxCalloc(buflen, sizeof(char));
	    if (buf == NULL)
	      mexErrMsgTxt("Not enough heap space to hold string");
	    else {
		/* Copy the string data into buf. */
		status = mxGetString(cell_element_ptr, buf, buflen);
		if (status==0)
	
	    }
	}
#endif
		    plhs[0]=cell_element_ptr;
    }
}
