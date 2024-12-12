#include "mex.h"

void mexFunction (int nlhs, mxArray *plhs[],
                  int nrhs, const mxArray *prhs[]) 
{
  double        *pr, *v;
  mxArray       *field_value; 
  int           n, i, *j, l, *ir, *jc, dims[2] = {1,1};
  const char    *field_names[] = {"pr", "ir", "jc"};

  pr = mxGetPr (prhs[0]); ir = mxGetIr (prhs[0]); jc = mxGetJc (prhs[0]);

  plhs[0] = mxCreateStructArray(2, dims, 3, field_names);  

  n = mxGetNzmax (prhs[0]);
  field_value = mxCreateDoubleMatrix(1,n,mxREAL);
  v = mxGetPr (field_value); 
  mxSetField(plhs[0], 0, "pr", field_value);
  for (i=0;i<n;i++) { v[i] = pr[i]; }

  field_value = mxCreateDoubleMatrix(1,n,mxREAL);
  v = mxGetPr (field_value); 
  mxSetField(plhs[0], 0, "ir", field_value);
  for (i=0;i<n;i++) { v[i] = (double)(ir[i]);}

  n = mxGetN (prhs[0]);
  field_value = mxCreateDoubleMatrix(1,n+1,mxREAL);
  v = mxGetPr (field_value); 
  mxSetField(plhs[0], 0, "jc", field_value);
  for (i=0;i<=n;i++) { v[i] = (double)(jc[i]); }
}
