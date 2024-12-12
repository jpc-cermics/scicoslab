#include <mex.h> 

extern Gatefunc mex_mexfct;
static GenericTable Tab[]={
  {mex_gateway,mex_mexfct,"scimex"},
};
 
int C2F(libmex)()
{
  Rhs = Max(0, Rhs);
  (*(Tab[Fin-1].f))(Tab[Fin-1].name,Tab[Fin-1].F);
  return 0;
}
