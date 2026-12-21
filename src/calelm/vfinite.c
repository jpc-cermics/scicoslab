#include "../machine.h"

/* checks if all entries of a vector are finite */

extern int finite __PARAMS( (double v));

int C2F(vfinite)(int *n, double *v)
{
  int i;
  for (i=0; i < *n; i++) 
    if (finite(v[i])==0) return 0;
  return 1;
}

/* trick to avoid a warning when calling vfinite with stk and vfinite woth zstk 
 * when using zstk we use zfinite 
 */

int C2F(zfinite)(int *n, double *v)
{
  int i;
  for (i=0; i < *n; i++) 
    if (finite(v[i])==0) return 0;
  return 1;
}
