
/*
 *  MACHINE CONSTANTS
 *  Largest value of a Fortran default integer (C int).
 */

#include <limits.h>
#include "../machine.h"

int C2F(largestint)()
{
  return INT_MAX;
}
