#include "mex.h"

/* This example prints the contents of the patient[1].billing field. */ 
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
 mxArray  *field_array_ptr;
 double    value_in_billing_field;
 int       index, number_of_elements;

 /* Find the values of the billing field. */ 
   if (mxIsStruct(prhs[0]))  {

   /* Loop through each element of the structure. */ 
     number_of_elements = mxGetM(prhs[0]) * mxGetN(prhs[0]);
     for (index=0; index<number_of_elements; index++)  {

      /* Get the value in the "billing" field at this index. */
        field_array_ptr = mxGetField(prhs[0], index, "grade"); 

      /* The returned "field" is a pointer to a scalar mxArray. 
         Get the value associated with the scalar mxArray. */
        if (field_array_ptr)  {
           value_in_billing_field = mxGetScalar(field_array_ptr);
           mexPrintf("%g\n", value_in_billing_field); 
        }
        else
          mexWarnMsgTxt("Missing 'grade' field.");
     }
   }
   else
     mexErrMsgTxt("You must pass a structure mxArray.");
}

