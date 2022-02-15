#include "mex.h"
/* Display the names of all fields in the input structure. */ 
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 int          number_of_fields, field_num;
 const char  *field_name; 
 if (mxIsStruct(prhs[0]))  {
   number_of_fields = mxGetNumberOfFields(prhs[0]);
   if (number_of_fields == 0)
     mexWarnMsgTxt("This structure has no fields.");
   else  {
     /* Get the first field name, then the second, and so on. */ 
     for (field_num=0; field_num<number_of_fields; field_num++) {
       field_name = mxGetFieldNameByNumber(prhs[0], field_num);
       mexPrintf("%s\n", field_name);
     }
   }
 }
 else
   mexErrMsgTxt("You must pass a structure mxArray.");
}
























