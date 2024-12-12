/* Identity function in Scilab by calling blas function dcopy
         input:  one double matrix A m1 x n1 
         output: one double matrix B m1 x n1, copy of A.
scilab call:
-->B=cblas_dcopy(A)
cblas call:
cblas_dcopy(n,A,1,B,1)   (n=m1*n1 entries of matrix A are copied into matrix B)
*/
  
#include "stack-c.h"

int cblas_dcopy_gate(fname) 
     char *fname;
{
  static int incx=1, incy=1, m1, n1, l1, l2;
  static int minlhs=1, minrhs=1, maxlhs=1, maxrhs=1;
  
  CheckRhs(minrhs,maxrhs) ;  /* one input */
  CheckLhs(minlhs,maxlhs) ;  /* one output */

  GetRhsVar(1, "d", &m1, &n1, &l1);   /* Get input variable A (number 1) */
  CreateVar(2, "d", &m1, &n1, &l2);   /* Create output variable B (number 2) */
  /* call dcopy (all args are pointers, e.g. value of A(1,1) is *stk(l1)  */ 
  cblas_dcopy( m1*n1, stk(l1), incx, stk(l2), incy ); 
  /*  return B (i.e. variable number 2) to scilab as output number 1  */
  LhsVar(1)=2;
  return 0;
}



