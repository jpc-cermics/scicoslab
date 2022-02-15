#include "mex.h"

/* This example changes numerical wind speeds into textual wind speeds for
   every element in an input structure. */

mxArray * RedoTheSpeedField(const mxArray  *array_ptr)
{
    mxArray  *old_field, *low_array_ptr, *high_array_ptr;
    mxArray  *tmpArray;
    double    wind_speed_as_a_number; 
    int       index, number_of_elements;
    
    high_array_ptr = mxCreateString("high");
    low_array_ptr = mxCreateString("low");

    tmpArray = mxDuplicateArray(array_ptr);
    
    /* Loop through each element of the structure. */ 
    number_of_elements = mxGetM(tmpArray) * mxGetN(tmpArray);
    for (index=0; index<number_of_elements; index++)  {
        
        /* Get the value in the "speed" field at this index. */
        old_field = mxGetField(tmpArray, index, "speed"); 
        
        /* The returned "field" is a pointer to a scalar mxArray. 
           Get the value associated with the scalar mxArray. */
        if (old_field!=(mxArray *)NULL)  {
            wind_speed_as_a_number = mxGetScalar(old_field);
            
            /* Assign the new field to the structure. */
            if (wind_speed_as_a_number > 15)    
              mxSetField(tmpArray, index, "speed", high_array_ptr);
            else 
              mxSetField(tmpArray, index, "speed", low_array_ptr);
            
        }
        else {
          /* Issue a warning message about a missing 'speed' field. */
          mexWarnMsgTxt("Missing 'speed' field.");
        }
    }
    return(tmpArray);
}


void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
    /* Make sure the input value is a structure. */ 

    if (mxIsStruct(prhs[0]))  
      plhs[0]=RedoTheSpeedField(prhs[0]);
    else
      mexErrMsgTxt("You must pass a structure mxArray.");
}
