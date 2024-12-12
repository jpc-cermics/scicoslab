#include "mex.h"
void
mexFunction(int nlhs,mxArray *plhs[],int nrhs,const mxArray *prhs[])
{
#define ROWS 3
#define COLS 80
#define PAGES 2
 int ndim = 3, dims[]={ROWS, COLS, PAGES};
 mxArray  *array_ptr;
 static char  *Shake[ROWS] = {"Hamlet",
                              "The Tempest",
                              "The Twelfth Night"};
 static char  *Twain[ROWS] = {
                     "A Connecticut Yankee in King Arthur's Court",
                     "The Adventures of Huckleberry Finn",
                     "Tom Sawyer"};
 mxChar  *pr, *original_pr;
 char    *ptr_to_seed_data;
 int      c;

 /* Create a 3-Dimensional character mxArray. */ 
   array_ptr = mxCreateCharArray(ndim, dims);
   if (array_ptr == NULL)
     mexErrMsgTxt("Could not create Character mxArray.");
 
 /* Copy Shake into the mxArray one character at a time. */
   original_pr = (mxChar *)mxGetPr(array_ptr);
   for (c=0; c<ROWS; c++)  {
      pr = original_pr + c; 
      ptr_to_seed_data = Shake[c]; 
      while (*ptr_to_seed_data)  {
           *pr = (mxChar)*ptr_to_seed_data;
           pr += ROWS;
           ptr_to_seed_data++;
      }
   }
      
 /* Copy Twain into the mxArray one character at a time. */
   original_pr = (mxChar *)mxGetPr(array_ptr);
   original_pr += (ROWS * COLS); /* move forward one page. */
   for (c=0; c<ROWS; c++)  {
      pr = original_pr + c; 
      ptr_to_seed_data = Twain[c]; 
      while (*ptr_to_seed_data)  {
           *pr = (mxChar)*ptr_to_seed_data;
           pr += ROWS;
           ptr_to_seed_data++;
      }
   }
   nlhs=1;
   plhs[0]=array_ptr;

}
 
