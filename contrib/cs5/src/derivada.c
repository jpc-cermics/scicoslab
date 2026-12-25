#include <stdlib.h>

/*
 * First and second derivatives, along the direction dir (one value per
 * route), of the cost function of the traffic assignment problem:
 *   dF(a) = Sum_r dir(r) x d_pq(r) x delta(a,r)
 *   der   = Sum_a t_a(f_a)  x dF(a)
 *   der2  = Sum_a t'_a(f_a) x dF(a)^2
 * Returns 1 if memory allocation fails.
 */

int DH(int *tl,int *hd,double *dd, int nr, int na,double *t, double *dt,
       int *rutas, int*mapa, int *selva, int *rutaOD,double *dir,
       double *der, double *der2)
{
  int a,k,r,un,ua,arbol;
  double *dF;

  *der=0;
  *der2=0;

  dF = (double*) calloc(na,sizeof(double));
  if ( dF == NULL ) return 1;

  for (r=0;r<nr;r++)
    {
      /* walk along route r, from its destination to its origin */
      k=rutaOD[r]-1;
      un=hd[k]-1;
      arbol=mapa[2*(rutas[2*r]-1)]-1;
      ua=selva[arbol+un]-1;
      while (ua>-1)
	{
	  dF[ua]+=dir[r]*dd[k];
	  un=tl[ua]-1;
	  ua=selva[arbol+un]-1;
	}
    }

  for (a=0;a<na;a++)
    {
      *der+=t[a]*dF[a];
      *der2+=dt[a]*dF[a]*dF[a];
    }

  free(dF);
  return 0;
}
