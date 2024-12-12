#include "mex.h" 
      
extern Gatefunc mxgetm;
extern Gatefunc mxgetn;
extern Gatefunc mxgetinf;
extern Gatefunc mxcreatenumericarray;
extern Gatefunc mxcreatesparse;
extern Gatefunc mxgetnzmax;
      
static GenericTable Tab[]={ 
{mex_gateway, mxgetm,"err msg"},
{mex_gateway, mxgetn,"err msg"},
{mex_gateway, mxgetinf,"err msg"},
{mex_gateway, mxcreatenumericarray,"err msg"},
{mex_gateway, mxcreatesparse,"err msg"},
{mex_gateway, mxgetnzmax,"err msg"},
   }; 
    
int C2F(generic_gateway)() 
{  Rhs = Max(0, Rhs);   
(*(Tab[Fin-1].f))(Tab[Fin-1].name,Tab[Fin-1].F); 
return 0; 
}; 
