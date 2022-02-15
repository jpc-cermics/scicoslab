#include "mex.h"
      
extern Gatefunc mex_mxCalcSingleSubscript;
      
static GenericTable Tab[]={ 
{mex_gateway, mex_mxCalcSingleSubscript,"err msg"},
                          };      
      
int C2F(matlablib_gateway)()
{ Rhs = Max(0, Rhs); 
(*(Tab[Fin-1].f))(Tab[Fin-1].name,Tab[Fin-1].F);
 return 0;
}
 /* */ 
