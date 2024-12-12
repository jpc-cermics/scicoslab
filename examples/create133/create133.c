#include  "stack-c.h"

/*********************************************************
 *  To create a user-defined object, use CreateData(k,n) where n is the     
 *  byte size of the newly created object with number k.                     
 *  Then fill header = (int *) GetData(k) by your stuff.                    
 *  You can, e.g., define values = (double *) header; and fill values[l+1], 
 *  values[l+2],  by double with l=size of header expressed in bytes.       
 *  header[0]=t defines the type t (integer) of the newly reated object     
 *  At the scilab prompt, use typename(name,t) to associate a name to the   
 *  newly created object, and allows overloaded operations on objects of    
 *  type t.
 *********************************************************/ 
 
int create133(fname)
     char* fname;
{ 
  int *header;
  double *data;
  CheckRhs(0,1);  
  CheckLhs(1,1);
  /* Creating variable #1  : size = 4 int + 3 double */
  CreateData(1, 4*sizeof(int) + 3*sizeof(double));
  /* Defining a variable of type 133 : header =[133,1,3,0] *
   * values = [33,44,55]  (double)                         */
  header = GetData(1);    
  header[0]=133;  header[1]=1;  header[2]=3;  header[3]=0;  
  data = (double *) &header[4];
  data[0]=33; data[1]=44; data[2]=55; 
  /* Apart from header[0] this is a standard real matrix   *
   * with header[1]=1 row  and header[2]=3 columns         *
   * header[3]=0 for real matrices                         *
   * header[0]=133  means that we create an object with    *
   * type 133                                              */
  LhsVar(1)=1;
  return 0;
}

int show(fname)
     char* fname;
{
  int *header;
  CheckRhs(1,1);  
  CheckLhs(1,1);   
  /* Transforming a variable of type 133 into a standard *
   * matrix. Standard matrices have type=1               */
  header = GetData(1);
  header[0]=1;
  LhsVar(1)=1;
  return 0;
}
