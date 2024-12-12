#include "mex.h"

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
  int *loci; int k;
    double *loc;
    loci=mxGetLogicals(prhs[0]);
    for (k=0; k<20; k++) printf("%d \n", loci[k]);
}



