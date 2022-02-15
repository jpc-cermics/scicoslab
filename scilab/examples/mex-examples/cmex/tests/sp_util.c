#include "mex.h" 
#include <math.h>
#include <stdlib.h>
/*   #include "matrix.h"  */
#include <string.h>



/* ------------------------------------------------------------------*/
/*      C: function :       heapsort, two *double fields are sorted  */
/* ------------------------------------------------------------------*/
void hpsort(const int n, double ra[], double rb[]) {
  unsigned long  i, ir, j, l;
  double         rra, rrb;

  ra--; rb--;                                   /* just for shifting */

  if (n<2)  return; 
  l = (n >> 1)+1; 
  ir = n;

  for (;;) {
    if (l>1) { rra = ra[--l]; rrb = rb[l];}
    else {
      rra = ra[ir];    rrb = rb[ir];
      ra[ir] = ra[1];  rb[ir] = rb[1];
      if (--ir == 1) {
        ra[1]  = rra;  rb[1]  = rrb;
        break;
      }
    }
    i = l; 
    j = l+l;
    while (j<=ir) {
      if ( j<ir && ra[j]<ra[j+1] ) j++;
      if ( rra<ra[j] ) {
        ra[i]=ra[j]; rb[i]=rb[j];
        i=j;
        j <<= 1;
      }
      else j = ir+1;
    }
    ra[i] = rra;  rb[i] = rrb;
  }
  ra++; rb++;                                   /* just for shifting */
}

/* ------------------------------------------------------------------  */
/*      C: function :       heapsort, three *double fields are sorted  */
/* ------------------------------------------------------------------  */
void hpsortc(const int n, double ra[], double rb[], double rc[]) {
  unsigned long  i, ir, j, l;
  double         rra, rrb,rrc;

  ra--; rb--; rc--;         /* just for shifting */

  if (n<2)  return; 
  l = (n >> 1)+1; 
  ir = n;

  for (;;) {
    if (l>1) { rra = ra[--l]; rrb = rb[l]; rrc = rc[l];}
    else {
      rra = ra[ir];    rrb = rb[ir];   rrc = rc[ir];
      ra[ir] = ra[1];  rb[ir] = rb[1]; rc[ir] = rc[1];
      if (--ir == 1) {
        ra[1]  = rra;  rb[1]  = rrb; rc[1]  = rrc;
        break;
      }
    }
    i = l; 
    j = l+l;
    while (j<=ir) {
      if ( j<ir && ra[j]<ra[j+1] ) j++;
      if ( rra<ra[j] ) {
        ra[i]=ra[j]; rb[i]=rb[j]; rc[i]=rc[j];
        i=j;
        j <<= 1;
      }
      else j = ir+1;
    }
    ra[i] = rra;  rb[i] = rrb; rc[i] = rrc;
  }
  ra++; rb++;rc++;         /* just for shifting */
}


/* ------------------------------------------------------------------*/
/*            calculate X'*K*X                                       */
/*            X is a 3x3 block                                       */
/* ------------------------------------------------------------------*/
void x_k_x (const double* x, const double* y, double* result, int YN) { 
  int             i, j, k, l, m, IJ;   
  double          S;
  const double    *xp, *yp;
  double          *zp, *z1;
    
  z1 = mxCalloc (YN*YN, sizeof(double));         /* memory allocation for z1 */
  for (i=0; i<YN; i+=3) {                     /* calculate block (i,j) */
    for (j=0; j<YN; j+=3) {   
    IJ = i + j*YN;
      for (k=0; k<3 ; k++)  {                 /* calculate z1(i+k,j+l) */
        for (l=0; l<3 ; l++)  {   
        xp = x + 3*k;
        yp = y + IJ + l*YN;
        S = 0.0;
          for (m=0; m<3 ; m++, xp++, yp++)  S += (*xp) * (*yp);
        z1[IJ + k + l*YN] = S; 
        } 
      }
    }
  }
  for (i=0; i<YN; i+=3) {                     
    for (j=0; j<YN; j+=3) {   
    IJ = i + j*YN;
      for (k=0; k<3 ; k++)  {                 
        for (l=0; l<3 ; l++)  {
        xp = x + 3*l;
        zp = result + IJ + k + l*YN;          /* calculate zp(i+k,j+l) */
        S = 0.0;
        for (m=0; m<3 ; m++, xp++)  S += z1[IJ + k + m*YN] * (*xp);
        *zp = S;  
        } 
      }
    }
  }
  mxFree (z1);                                    /* desallocate z1 */
}

/* ------------------------------------------------------------------------ */
/*             The gatewayfunction                                          */
/* ------------------------------------------------------------------------ */

void mexFunction (int nlhs, mxArray *plhs[],
                  int nrhs, const mxArray *prhs[]) {
  char  *buf ;

  int   buflen, i, i1;
  int   status;


  if (nrhs==0)  {
  double *a;
  plhs[0] = mxCreateDoubleMatrix (1, 1, mxREAL);
  a = mxGetPr (plhs[0]);  *a=1.0001;  return; 
  }

  /* to choose the function wanted */
  buflen = (mxGetM (prhs[0]) * mxGetN(prhs[0])) + 1;
  buf = mxCalloc (buflen, sizeof(char));
  status = mxGetString (prhs[0], buf, buflen);

/*----------------------------------------------------------- ismex */
  if (!strcmp("ismex",buf))  {
  double *a;

  plhs[0] = mxCreateDoubleMatrix (1, 1, mxREAL);
  a = mxGetPr (plhs[0]);
  *a=1.0;

/*----------------------------------------------------------- ismex */
} else  if (!strcmp("issdt",buf))  {
  double *a;

  plhs[0] = mxCreateDoubleMatrix (1, 1, mxREAL);
  a = mxGetPr (plhs[0]);
  *a=0.0;

/*----------------------------------------------------------------- profile */
}  else if (!strcmp("profile",buf)) {
  double        *prind;
  int           *ir, *jc, N, i;
  
  /* check for proper number of arguments */
  if (nrhs != 2) mexErrMsgTxt ("Two inputs required."); 
  if (!mxIsSparse(prhs[1])) mexErrMsgTxt ("Matrix must be sparse.");

  N = mxGetN (prhs[1]); 
  ir = mxGetIr(prhs[1]); jc = mxGetJc(prhs[1]);  
  /* create matrix for return arguments */
  plhs[0] = mxCreateDoubleMatrix (N, 1, mxREAL); prind = mxGetPr (plhs[0]);

  /* calculate the profile prind of sparse matrix  */
  for (i=0; i<N; i++, prind++)   *prind = (double)(i-ir[(jc[i])]+1);
  
    

}/* k = sp_util('spind',k,ind); ------------------------------*/
else if (!strcmp("spind",buf))  {

  int        i, j, k, Nk, Nind, Nc, nzmax, cj;
  double     *ind, *pr, *pI, *ir_tmp, N, nj, kR;
  int        *ir, *jc, *rind, *ip;

  /* check if input is sparse */
  if (!mxIsSparse (prhs[1])) mexErrMsgTxt ("Matrix must be sparse.");
  if (nrhs != 3) mexErrMsgTxt ("three inputs are required."); 
  if (nlhs != 1) mexErrMsgTxt ("one output is required."); 
 
  pr = mxGetPr (prhs[1]); ir = mxGetIr (prhs[1]); jc = mxGetJc (prhs[1]);  

  Nk = mxGetN (prhs[1]); N = (double)(Nk);  Nc = jc[Nk];

  /* Get the starting position of indexation vector and its size */
  ind = mxGetPr (prhs[2]); Nind = mxGetM(prhs[2])*mxGetN(prhs[2]);


  if (Nind==Nk) {                   /* all rows are kept ---------*/

  /* This is very dirty : explicit modification of input */ 

    rind = mxCalloc (Nk,sizeof(int));
    for (i=0;i<Nind;i++) {j = (int)(ind[i])-1;
     if (j>Nk) mexErrMsgTxt ("Index larger than sparse matrix size"); 
     rind[j] = i;
    }
    ir_tmp = mxCalloc (jc[Nk],sizeof(double));
    for (i=0; i<Nk; i++) { kR=(double)(rind[i])*N+.1;
      for (j=jc[i]; j<jc[i+1]; j++) {
        ir_tmp[j] = kR+(double)(rind[ir[j]]);
      }
    }
    if (mxIsComplex(prhs[1])) {
      pI = mxGetPi (prhs[1]); 
      hpsortc (jc[Nk], ir_tmp, pr,pI); }/* sort ir_tmp, rearrange pr,pI */ 
    else {
      hpsort (jc[Nk], ir_tmp, pr); }/* sort ir_tmp, rearrange pr */ 

    k=0; nj=0; for (i=0;i<jc[Nk];i++){
      j = (int)(ir_tmp[i]/N);
      while (k!=j) {k++;jc[k]=i;nj=N*(double)(j);} /* column starts */
      ir[i] = (int)(ir_tmp[i]-nj);
    }
    while (k<Nind) {k++;jc[k]=jc[Nk];}

    plhs[0]=(mxArray *)(prhs[1]);
    /*    nzmax = jc[Nk];
    plhs[0] = mxCreateSparse (Nind,Nind,nzmax,mxREAL);
    ip = mxGetJc (plhs[0]);  for (i=0;i<=Nind;i++) {ip[i]=jc[i];}
    ip = mxGetIr (plhs[0]);  ind = mxGetPr (plhs[0]);
    for (i=0;i<nzmax;i++) {ip[i]=ir[i];ind[i]=pr[i];}*/
  }
  else {                 /* some rows are deleted ------------------ */

  rind = mxCalloc (Nk,sizeof(int));
  for (i=0;i<Nk;i++) rind[i] = Nk;
  for (i=0;i<Nind;i++) {j = (int)(ind[i])-1;
   if (j>Nk) mexErrMsgTxt ("Index larger than sparse matrix size"); 
   rind[j] = i;
  }

  ir_tmp = mxCalloc (jc[Nk],sizeof(double)); nj = N*(N+1);
  for (i=0; i<Nk; i++) { 
      if (rind[i]==Nk) {for (j=jc[i]; j<jc[i+1]; j++) {ir_tmp[j]=nj;}}
      else {kR=(double)(rind[i])*N+.1;
        for (j=jc[i]; j<jc[i+1]; j++) {
          cj=rind[ir[j]]; if (cj==Nk) ir_tmp[j] = nj;
          else ir_tmp[j]=kR+(double)(cj);}
      }
  }
  if (mxIsComplex(prhs[1])) {
      pI = mxGetPi (prhs[1]); 
      hpsortc (jc[Nk], ir_tmp, pr,pI); }/* sort ir_tmp, rearrange pr,pI */ 
  else {
      hpsort (jc[Nk], ir_tmp, pr); }/* sort ir_tmp, rearrange pr */ 

  k=0;jc[0]=0;nzmax=0;nj=0; for (i=0;i<jc[Nk];i++){
      j = (int)(ir_tmp[i]/N);
      if (j>=Nk){if (nzmax==0) {nzmax=i;} i = jc[Nk];}
      else {j = (int)(ir_tmp[i]/N);
       while (k!=j) {k++;jc[k]=i;nj=N*(double)(j);} /* column starts */
       ir[i] = (int)(ir_tmp[i]-nj);
      }
      /*printf("(%i,%i,%i,%5.1f)",i,j,k,pr[i]);*/
  }
  if (nzmax==0) nzmax = jc[Nk];
  while (k<Nind) {k++;jc[k]=nzmax;}

  if (mxIsComplex(prhs[1])) {
    plhs[0] = mxCreateSparse (Nind,Nind,nzmax,mxCOMPLEX);
    ip = mxGetJc (plhs[0]);   for (i=0;i<=Nind;i++) {ip[i]=jc[i];}
    ip=mxGetIr (plhs[0]); ind = mxGetPr (plhs[0]); ir_tmp = mxGetPi (plhs[0]);
    for (i=0;i<nzmax;i++) {ip[i]=ir[i];ind[i]=pr[i];ir_tmp[i]=pI[i];}}
  else {
    plhs[0] = mxCreateSparse (Nind,Nind,nzmax,mxREAL);
    ip = mxGetJc (plhs[0]);   for (i=0;i<=Nind;i++) {ip[i]=jc[i];}
    ip = mxGetIr (plhs[0]);  ind = mxGetPr (plhs[0]);
    for (i=0;i<nzmax;i++) {ip[i]=ir[i];ind[i]=pr[i];}}

  }

}/*--------------------------------------------------------- xkx  */
  else if (!strcmp("xkx",buf))  {

  double       *x ,*y , *yi,  *z, *zi;
  int          xm, xn, yn, ym;
  
  /* check for proper number of arguments */
  if (nrhs != 3) {
    mexErrMsgTxt ("Three inputs required.");
  } 
  else if(nlhs!=1) {
    mexErrMsgTxt ("One output required.");
  }
  
  /* check the inputs sizes */
  xm = mxGetM (prhs[1]);  ym = mxGetM (prhs[2]);
  xn = mxGetN (prhs[1]);  yn = mxGetN (prhs[2]);
  if (xn != 3 || xm != 3) mexErrMsgTxt ("First argument X must be 3 by 3 in c = xkx(X,K)");
  if    (ym != yn) mexErrMsgTxt ("3rd argument K must be N by N in c = xkx(X,K)");
  if    (ym <= 3 ) mexErrMsgTxt ("3rd argument K must be larger than 3 by 3 in c = xkx(X,K)");

  /* check if K is a multiple of 3  */
  if ( (double)(ym)/3!=ym/3 || (double)(yn)/3!=yn/3 ) mexErrMsgTxt ("3rd argument must have a size multiple of 3.");

  if (mxIsSparse(prhs[2])) mexErrMsgTxt ("k must be full");
  /* create matrix for the return argument */
  if (mxIsComplex(prhs[2])) { plhs[0] = mxCreateDoubleMatrix (yn, yn, mxCOMPLEX);}
  else  plhs[0] = mxCreateDoubleMatrix (yn, yn, mxREAL);

  /* assign pointers to each input and output */
  x = mxGetPr (prhs[1]); y = mxGetPr (prhs[2]);           /* for input  */
  z = mxGetPr (plhs[0]);                                 /* for output */

  if (mxIsComplex (prhs[1])) mexErrMsgTxt ("Matrix of basis change must not be complex.");

  if (mxIsComplex (prhs[2])) { 
     yi = mxGetPi (prhs[2]);
     zi = mxGetPi (plhs[0]);
     x_k_x (x, yi, zi, yn);
  }

  /* call the subroutine xkx */
  x_k_x (x, y, z, yn); 

}/* ----------------------------------------------------------------
out1 = sp_util('mind',ki, ke,length(Up.DOF),[mind]); */
else if (!strcmp ("mind",buf))  {

  double  *mind, *ind, *kind, *data, K, nj, cur, nex, *pr, *r1, *r2; 
  int     i, j, k, l, Idata, NE, *jci, n, nzmax, nzc, *ir, *jc;

  if (nrhs<4) mexErrMsgTxt ("Bad number of inputs.");
  if (nlhs>1) mexErrMsgTxt ("Bad number of outputs.");
  if (mxIsComplex(prhs[2])) mexErrMsgTxt ("ke must be real");
  if (mxIsSparse(prhs[1])) mexErrMsgTxt ("ki must be full");
  if (mxIsSparse(prhs[2])) mexErrMsgTxt ("ke must be full");

  data = mxGetPr (prhs[2]);    Idata = mxGetM (prhs[2]);
  if (Idata==0)  { /* safe return if empty matrix */
    K = *mxGetPr (prhs[3]); n = (int)(K+.1);
    plhs[0] = mxCreateSparse (n,n,0,mxREAL);
    return;
  }
  
  if (nrhs==5)  {/* mind is given */

  r1 = mxGetPr (prhs[4]);     NE = mxGetM (prhs[4]); 
  mind = mxCalloc (3*NE,sizeof(double));
  for (i=0; i<3*NE; i++)  mind[i]=r1[i];
  r1 = mind+NE; r2 = mind+2*NE; 
  hpsortc (NE,mind,r1,r2); /* sort mind */ 

  for (j=0;j<NE;j++) { /* loop on blocks */
   K = mind[j+2*NE];
   if (mind[j]<1)  mexErrMsgTxt ("indices must be positive");
   if (mind[j+NE]>(double)(Idata+.5))  mexErrMsgTxt ("mind > size(data)");
   if (K==0.0) {
     for (k=(int)(mind[j]-.99);k<=(int)(mind[j+NE]-.99);k++) {data[k] = 0.0;}
   }
   else if (K!=1.0) {
     for (k=(int)(mind[j]-.99);k<=(int)(mind[j+NE]-.99);k++) {data[k] *= K;}
   }
  }} /* end of mind multiplication */

  /* Get the starting positions of the inputs */ 
  ind = mxGetPr (prhs[1]);    NE = mxGetM (prhs[1]);
  if (mxGetM (prhs[3]) == 2 || mxGetN (prhs[3]) == 2) {
    pr = mxGetPr (prhs[3]); n = (int)(pr[1]+.1); 
    if (n>NE){ mexErrMsgTxt ("NW must be <= length(ki)");}
    NE=n; 
  } 
  if (mxGetM (prhs[1])!=mxGetM (prhs[2])) {
      mexErrMsgTxt ("data and index must have the same size");}
  K = *mxGetPr (prhs[3]); n = (int)(K+.1);

  /* sort ind and rearrange data in the same way */ 
  hpsort (NE, ind, data);
  if (ind[NE-1]>((double)n)*((double)n)) {
   mexErrMsgTxt ("index exceeds matrix dimension (ki>N^2)");
  }

  /* eliminate repeated values */

  jci = mxCalloc(n+1, sizeof(int));  for(k=0;k<=n;k++){jci[k]=0;}
  i=0; cur = ind[i]-1;j=(int)(cur/K);nj=K*(double)(j)-0.1;
  ind[i]=cur-nj;l=(int)(ind[i]);  nzc = 0;

  for(k=1;k<NE;k++) {
     nex = ind[k]-1;
     if(nex==cur) { data[i]+=data[k]; }  /* sum repeated */
     else {
       if  (data[i]!=0.0) {/* (data[i]!=0.0)accepting non-zero new values */
         jci[j+1]++;i++;data[i]=data[k];}
       else {     /* removing zero new value */
          data[i]=data[k];/*jci[j+1]--;printf("bad");*/
       }
       cur = nex; ind[i]=cur-nj; l = (int)(ind[i]);
       if(l>=n){ /* new column */
         j=(int)(cur/K);nj=K*(double)(j)-0.1;
         ind[i]=cur-nj;l=(int)(ind[i]);
	 /*    if (ind[i] > 2.1475e+09)
    {printf("i (%i,%i) ind %.8f_%i\n",i,j,ind[i],(int)(ind[i]));}*/
       }
     }
  } /* loop on k */
  if (data[i]!=0.0) { jci[j+1]++; } else {i--;}

  nzmax = i+1;
  /* printf("nzmax %i",nzmax); */
  for(k=1;k<=n;k++){jci[k]+=jci[k-1];} /* cumsum for column starts */

  /* create sparse output matrix */

  plhs[0] = mxCreateSparse (n,n,nzmax,mxREAL);

  pr = mxGetPr (plhs[0]); ir = mxGetIr (plhs[0]); jc = mxGetJc (plhs[0]);
  memcpy (pr, data, nzmax*sizeof(double)); 
  memcpy (jc, jci, (n+1)*sizeof(int));
  for(k=0;k<nzmax;k++) { ir[k]=(int)(ind[k]); }

  /* mxDestroyArray(prhs[1]);
     mxDestroyArray(prhs[2]); */

  /*mxFree(jci);*/

}/* ----------------------------------------------------------------
out1 = sp_util('mindsym',ki, ke,length(Up.DOF),[mind]); */
else if (!strcmp ("mindsym",buf))  {

  double  *mind, *ki, *ke, K, nj, cur, nex, *pr, *r1, *r2; 
  int     i, i1,i2,j, k, l, Nke, NE, *jci, *jcj, n, nzmax, nzc, *ir, *jc;

  if (nrhs<4) mexErrMsgTxt ("Bad number of inputs.");
  if (nlhs>1) mexErrMsgTxt ("Bad number of outputs.");
  if (mxIsComplex(prhs[2])) mexErrMsgTxt ("ke must be real");
  if (mxIsSparse(prhs[1])) mexErrMsgTxt ("ki must be full");
  if (mxIsSparse(prhs[2])) mexErrMsgTxt ("ke must be full");
  if (mxGetM (prhs[1])!=mxGetM (prhs[2]))
        mexErrMsgTxt ("ki and ke must have the same size");

  ki = mxGetPr (prhs[1]);  ke = mxGetPr (prhs[2]);    Nke = mxGetM (prhs[2]);
  n = (int)(*mxGetPr (prhs[3]) +.1);
  if (Nke==0)  { plhs[0] = mxCreateSparse (n,n,0,mxREAL); return; }
 
  if (nrhs==5)  {/* mind is given */

  r1 = mxGetPr (prhs[4]);     NE = mxGetM (prhs[4]); 
  mind = mxCalloc (3*NE,sizeof(double));
  for (i=0; i<3*NE; i++)  mind[i]=r1[i];
  r1 = mind+NE; r2 = mind+2*NE;  hpsortc (NE,mind,r1,r2); /* sort mind */ 

  i=0; 
  for (j=0;j<NE;j++) { /* loop on elements with non-zero coefficients */
   /* printf("%i-%i ",i,(int)(mind[j]-.99)); */
   /* indices and coefficient */
   if (mind[j]<=mind[j+NE]) {
    i1=(int)(mind[j]-.99);  i2=(int)(mind[j+NE]-.99); K = mind[j+2*NE];
    if (i1<0)  mexErrMsgTxt ("indices must be positive");
    if (i2>Nke)  mexErrMsgTxt ("mind > size(ke)");
    if (K==1.0) { /* printf("km%4i %4i %4i %e\n",i,i1,i2,K); */
      if (i>i2) {} /* empty matrix */  
      else if (i!=i1) { /* translate if zero coef before */
        for (k=i1;k<=i2;k++) { ke[i] = ke[k];ki[i] = ki[k];i++; }
      } else if (i<i2+1) {i=i2+1;}
    } else if (K!=0.0) {
        for (k=i1;k<=i2;k++) {ke[i] = K*ke[k];ki[i] = ki[k];i++; }
    }
  }}; 
  if (i<=Nke) {Nke = i;}
  } /* end of mind multiplication */

  /*      for(k=0;k<NE;k++) {
    printf("mind %4i %4i %e\n",(int)(mind[k]),(int)(mind[k+NE]),mind[k+2*NE]);
    }
for(k=0;k<Nke;k++) {
    printf("%4i %e\n",(int)(ki[k]),ke[k]);
    }
  */
  if (Nke==0)  { plhs[0] = mxCreateSparse (n,n,0,mxREAL); return; }

  hpsort (Nke, ki, ke);
  if (ki[Nke-1]>((double)n)*((double)n)) {
   mexErrMsgTxt ("index exceeds matrix dimension (ki>N^2)");
  }
 
  /* eliminate repeated values */

  K = (double)(n); 
  jci = mxCalloc(n+1, sizeof(int));  for(k=0;k<=n;k++){jci[k]=0;}
  jcj = mxCalloc(n+1, sizeof(int));  for(k=0;k<=n;k++){jcj[k]=0;}
  i=0; cur = ki[i]-1;j=(int)(cur/K);nj=K*(double)(j)-0.1;
  ki[i]=cur-nj; l=(int)(ki[i]);  nzc = 0;

  for(k=1;k<Nke;k++) {
     nex = ki[k]-1;
     if (nex==cur) { ke[i]+=ke[k]; }  /* sum repeated */
     else {
       if  (ke[i]!=0.0) {/* (ke[i]!=0.0)accepting non-zero new values */
         jci[j+1]++; jcj[j+1]++; if(l!=j) {jcj[l+1]++;} else {nzc++;}
         i++;ke[i]=ke[k];}
       else {     /* removing zero new value */
          ke[i]=ke[k];
       }
       cur = nex; ki[i]=cur-nj; l = (int)(ki[i]);
       if(l>=n){ /* new column */
         j=(int)(cur/K);nj=K*(double)(j)-0.1;ki[i]=cur-nj;l=(int)(ki[i]);
       }
     }
  } /* loop on k */

  if (ke[i]!=0.0) {
    jci[j+1]++;jcj[j+1]++; if(l!=j) {jcj[l+1]++;} else {nzc++;}
  } else {i--;}

  for(k=1;k<=n;k++){jci[k]+=jci[k-1];jcj[k]+=jcj[k-1];} /* cumsum c. starts */

  /* create sparse output matrix */

  plhs[0] = mxCreateSparse (n,n,jcj[n],mxREAL);
  pr = mxGetPr (plhs[0]); ir = mxGetIr (plhs[0]); jc = mxGetJc (plhs[0]);
  memcpy (jc, jcj, (n+1)*sizeof(int));

  for(j=n-1;j>=0;j--) {
    /*  printf("\n j %i %i,",j+1,jci[j+1]-1);*/
     for(k=jci[j+1]-1;k>=jci[j];k--) {
         i = j+1; l = jcj[i]-1;pr[l] = ke[k];ir[l] = (int)(ki[k]);jcj[i]--;
	 /*         printf(" %i:%i:%i",i,l,ir[l],k);*/
	 i = ir[l]+1;
         if (i!=j+1){l=jcj[i]-1;pr[l] = ke[k]; ir[l] = j;jcj[i]--;}
     }
  }

  /*  mxFree(jci);mxFree(jcj);*/

}/* ----------------------------------------------------------------
sparse = sp_util('sp2st',k); */
else if (!strcmp ("sp2st",buf))  {

  double        *pr, *v;
  mxArray       *field_value; 
  int           n, i, *j, l, *ir, *jc, dims[2] = {1,1};
  const char    *field_names[] = {"pr", "ir", "jc"};

  pr = mxGetPr (prhs[1]); ir = mxGetIr (prhs[1]); jc = mxGetJc (prhs[1]);

  plhs[0] = mxCreateStructArray(2, dims, 3, field_names);  

  n = mxGetNzmax (prhs[1]);
  field_value = mxCreateDoubleMatrix(1,n,mxREAL);
  v = mxGetPr (field_value); 
  mxSetField(plhs[0], 0, "pr", field_value);
  for (i=0;i<n;i++) { v[i] = pr[i]; }

  field_value = mxCreateDoubleMatrix(1,n,mxREAL);
  v = mxGetPr (field_value); 
  mxSetField(plhs[0], 0, "ir", field_value);
  for (i=0;i<n;i++) { v[i] = (double)(ir[i]);}

  n = mxGetN (prhs[1]);
  field_value = mxCreateDoubleMatrix(1,n+1,mxREAL);
  v = mxGetPr (field_value); 
  mxSetField(plhs[0], 0, "jc", field_value);
  for (i=0;i<=n;i++) { v[i] = (double)(jc[i]); }

}/*---------------------------------------------------------  ERROR  */

else mexErrMsgTxt ("Unknown command.");     /*  error    */   
  }
 
