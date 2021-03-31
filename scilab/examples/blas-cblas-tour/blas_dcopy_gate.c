/* Identity function in Scilab by calling blas function dcopy
         input:  one double matrix A m1 x n1 
         output: one double matrix B m1 x n1, copy of A.
scilab call:
-->B=blas_dcopy(A)
blas call:
dcopy(n,A,1,B,1)   (n=m1*n1 entries of matrix A are copied into matrix B)
*/
#include "stack-c.h"

int blas_dcopy_gate(fname) 
     char *fname;
{
  static int n, incx, incy, m1, n1, l1, l2;  
  static int minlhs=1, minrhs=1, maxlhs=1, maxrhs=1;
  static int nb;
  
  CheckRhs(minrhs,maxrhs) ;  /* one input */
  CheckLhs(minlhs,maxlhs) ;  /* one output */

  GetRhsVar(1, "d", &m1, &n1, &l1);   /* Get input variable A (number 1) */
  CreateVar(2, "d", &m1, &n1, &l2);   /* Create output variable B (number 2) */
  /* call dcopy (all args are pointers, e.g. value of A(1,1) is *stk(l1)  */
  /* Use C2F(dcopy) since dcopy is a fortran routine in the Blas library */
  C2F(dcopy)( (n=m1*n1,&n), stk(l1), (incx=1,&incx), stk(l2), (incy=1,&incy) ); 
  /*  return B (i.e. variable number 2) to scilab as output number 1  */
  LhsVar(1)=2;
  return 0;
}



