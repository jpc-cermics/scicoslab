/* $Revision: 1.2 $ */
#include "mex.h"



void analyze_string(const mxArray *ap) { mexPrintf("string\n"); }
void analyze_structure(const mxArray *ap) { mexPrintf("struct\n");  }
void analyze_sparse(const mxArray *ap) { mexPrintf("sparse\n"); }
void analyze_cell(const mxArray *ap) { mexPrintf("cell\n"); }
void analyze_numeric(const mxArray *ap) {mexPrintf("numeric\n");  }


/* BEGIN */
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 mxClassID  category; 

    category = mxGetClassID(prhs[0]);
    switch(category)  {
      case mxCHAR_CLASS:    analyze_string(prhs[0]);     break;
      case mxSTRUCT_CLASS:  analyze_structure(prhs[0]);    break;
      case mxSPARSE_CLASS:  analyze_sparse(prhs[0]);       break;
      case mxCELL_CLASS:    analyze_cell(prhs[0]);         break;
      case mxUNKNOWN_CLASS: mexWarnMsgTxt("Unknown class."); break;
      default:              analyze_numeric(prhs[0]);      break;
    }
/* END */
}
