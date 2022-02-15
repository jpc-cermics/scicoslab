#include "mex.h"
/*  A(2,3)=3; A=mtlb_sparse(sparse(A)); mxgetnzmax(A)      */   
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int nzmax, nnz, columns;
 double *Pr; int *Ir; int *Jc;
 int *loci;
  if (mxIsSparse(prhs[0]))  {
    nzmax = mxGetNzmax(prhs[0]);
    columns = mxGetN(prhs[0]);
    nnz = *(mxGetJc(prhs[0]) + columns);
    Pr = mxGetPr(prhs[0]);
    Ir = mxGetIr(prhs[0]);
    Jc = mxGetJc(prhs[0]);
    mexPrintf("nnz = %i  \n", nnz);
    mexPrintf("nzmax = %i \r \n", nzmax);
    mexPrintf("M = %i \r \n", mxGetM(prhs[0]));
    mexPrintf("N = %i \r \n", mxGetN(prhs[0]));
    mexPrintf("Jc = %i %i %i %i \r \n", Jc[0], Jc[1], Jc[2], Jc[3]);
    mexPrintf("Ir = %i %i %i %i %i %i\r \n", Ir[0], Ir[1], Ir[2], Ir[3], Ir[4], Ir[5]);
    mexPrintf("Pr = %f %f %f %f %f %f\r \n", Pr[0], Pr[1], Pr[2], Pr[3], Pr[4], Pr[5]);
    mxSetNzmax(prhs[0], 100);
    nzmax = mxGetNzmax(prhs[0]);
    columns = mxGetN(prhs[0]);
    nnz = *(mxGetJc(prhs[0]) + columns);
    Pr = mxGetPr(prhs[0]);
    mexPrintf("nnz = %i  \n", nnz);
    mexPrintf("nzmax = %i \r \n", nzmax);
    mexPrintf("M = %i \r \n", mxGetM(prhs[0]));
    mexPrintf("N = %i \r \n", mxGetN(prhs[0]));
    mexPrintf("Jc = %i %i %i %i \r \n", Jc[0], Jc[1], Jc[2], Jc[3]);
    mexPrintf("Ir = %i %i %i %i %i %i\r \n", Ir[0], Ir[1], Ir[2], Ir[3], Ir[4], Ir[5]);
    mexPrintf("Pr = %f %f %f %f %f %f\r \n", Pr[0], Pr[1], Pr[2], Pr[3], Pr[4], Pr[5]);
  }
  else
    mexErrMsgTxt("First argument must be a sparse array."); 
}

