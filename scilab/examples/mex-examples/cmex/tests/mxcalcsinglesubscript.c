#include "mex.h"
/*   A(2,3,4)=1; setfield(2,int32(getfield(2,A)),A); 
 *   mxcalcsinglesubscript(A,[2,3,4])==1           */
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
    int     nsubs, index, x; 
    double  *temp;
    int     *subs;
      
    /* Check for proper number of input and output arguments */    
    if (nrhs != 2) {
	mexErrMsgTxt("Two input arguments required.");
    } 
    if (nlhs > 1) {
	mexErrMsgTxt("Too many output arguments.");
    }
        
    /* Check data type of first input argument */
    if (!mxIsDouble(prhs[0])) {
	mexErrMsgTxt("First input argument must be a double.");
    }
    /* Check data type of second argument */
    if (!mxIsDouble(prhs[0]) || mxIsComplex(prhs[0])) {
	mexErrMsgTxt("Second input argument must be a real double.");
    }
    /* Get the number of dimensions in array */
    nsubs=mxGetNumberOfDimensions(prhs[0]);
      
    /* Check for the correct number of indices  */
    if (mxGetNumberOfElements(prhs[1]) != nsubs){
	mexErrMsgTxt("You must specify an index for each dimension.");
    }

    /* Allocate memory for the subs array on the fly */
    subs=mxCalloc(nsubs,sizeof(int));
      
    /* Get the indices and account for the fact that MATLAB is 1
       based and C is zero based.  While doing this, check to make
       sure that an index was not specified that is larger than size
       of input array */

    temp=mxGetPr(prhs[1]);
        for (x=0;x<nsubs;x++){
	  subs[x]=(int)temp[x]-1; 
          printf("%i \n",  (mxGetDimensions(prhs[0]))[x] );
	    }

    /* Find the index of location selected.  Note, for example, that
       (3,4) in MATLAB corresponds to (2,3) in C. */
    index = mxCalcSingleSubscript(prhs[0], nsubs, subs); 
    /* Create the output array */
    plhs[0] = mxCreateDoubleMatrix(1, 1, mxREAL);
      
    /* Free allocated memory*/
    mxFree(subs);
      
    /* Assign value in C based array to plhs. */
    mxGetPr(plhs[0])[0]= mxGetPr(prhs[0])[index];
}
