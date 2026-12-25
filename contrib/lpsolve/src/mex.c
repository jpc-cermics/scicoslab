/* mex entry point of sclpsolve (see lpsolve.c) */
#include <mex.h>
#include "lpsolvecaller.h"

extern callerPrototype(drivername);

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, mxArray *prhs[])
{
  sclpsolve(nlhs, plhs, nrhs, prhs);
}
