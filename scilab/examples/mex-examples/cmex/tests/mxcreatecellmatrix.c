#include "mex.h"
void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
 int      rows=2, cols=2; 
 mxArray *cell_array_ptr;
 cell_array_ptr = mxCreateCellMatrix(rows, cols);
 plhs[0] = cell_array_ptr;
}
