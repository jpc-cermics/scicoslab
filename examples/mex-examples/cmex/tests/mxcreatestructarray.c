#include "mex.h"
#include <string.h>

void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
#define  rows 3
#define  cols 2
#define  TOTAL_ELEMENTS (rows * cols)
 int      ndim = 2, dims[2] = {rows, cols};
 int      number_of_fields=2; 
 const char *field_names[] = {"name", "grade"};
 const char *names_values[] = {"Rachel","Aysha","Maria",
                               "Per","Martin","Bob"};
 double    *pr;
 double    grades_values[]={133, 95, 95, 97, 98, 96};
 mxArray  *field_value, *struct_array_ptr, *www; 
 int       index;
 
 unsigned char  *start_of_pr, *start_of_pi;
 mxArray *array_ptr;
 size_t   bytes_to_copy;

 /* Create a 2-by-3 array of structs. */ 
 struct_array_ptr = mxCreateStructArray(ndim, dims,  number_of_fields, field_names);
   if (struct_array_ptr == NULL)
     mexErrMsgTxt("Could not create struct array.\n");

 /* Populate the 6 grade fields. */ 
   for (index=0; index<TOTAL_ELEMENTS; index++) {
      field_value = mxCreateDoubleMatrix(1,1,mxREAL);
      pr=mxGetPr(field_value);
      memcpy(pr, &grades_values[index], sizeof(double));
      mxSetField(struct_array_ptr, index, "grade", field_value);
      mxDestroyArray(field_value);
   }
 /* Populate the 6 name fields. */ 
   for (index=0; index<TOTAL_ELEMENTS; index++) {
      field_value = mxCreateString(names_values[index]);
      mxSetField(struct_array_ptr, index, "name", field_value);
      mxDestroyArray(field_value);
   }
  nlhs=1;
  plhs[0] = struct_array_ptr;
  return;
}

