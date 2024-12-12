#include <mex.h> 

extern Gatefunc mex_mxcreatesparse;
extern Gatefunc mex_mxgetnzmax;
extern Gatefunc mex_mxcalcsinglesubscript;
extern Gatefunc mex_mxcalcsinglesubscript1;
extern Gatefunc mex_mxcalcsinglesubscript2;
extern Gatefunc mex_mxcalloc;
extern Gatefunc mex_mxbool;
extern Gatefunc mex_mxshow;
extern Gatefunc mex_mxclearlogical;
extern Gatefunc mex_mxcreatecellarray;
extern Gatefunc mex_mxcreatechararray;
extern Gatefunc mex_mxcreatecharmatrix;
extern Gatefunc mex_mxcreatecharmatrixfromstr;
extern Gatefunc mex_mxcreatedoublematrix;
extern Gatefunc mex_mxcreatenumericarray;
extern Gatefunc mex_mxcreatestring;
extern Gatefunc mex_mxdestroyarray;
extern Gatefunc mex_mxgetcell;
extern Gatefunc mex_mxgetclassid;
extern Gatefunc mex_mxgetclassname;
extern Gatefunc mex_mxgetelementsize;
extern Gatefunc mex_mxgetfield;
extern Gatefunc mex_mxgetfieldnamebynumber;
extern Gatefunc mex_mxgetfieldbynumber;
extern Gatefunc mex_mxgetfieldnumber;
extern Gatefunc mex_mxgetinf;
extern Gatefunc mex_mxgetir;
extern Gatefunc mex_mxgetjc;
extern Gatefunc mex_mxgetm;
extern Gatefunc mex_mxgetn;
extern Gatefunc mex_mxgetname;
extern Gatefunc mex_mxgetnumberofdimension;
extern Gatefunc mex_mxgetnumberofelements;
extern Gatefunc mex_mxgetnumberoffields;
extern Gatefunc mex_mxgetpi;
extern Gatefunc mex_mxgetpr;
extern Gatefunc mex_mxgetpr2;
extern Gatefunc mex_mxgetscalar;
extern Gatefunc mex_mxgetscalar2;
extern Gatefunc mex_mxgetstring;
extern Gatefunc mex_mxiscell;
extern Gatefunc mex_mxischar;
extern Gatefunc mex_mxisclass;
extern Gatefunc mex_mxiscomplex;
extern Gatefunc mex_mxisempty;
extern Gatefunc mex_mxisinf;
extern Gatefunc mex_mxissparse;
extern Gatefunc mex_mxmalloc;
extern Gatefunc mex_mxsetcell;
extern Gatefunc mex_mxsetdimensions;
extern Gatefunc mex_mxsetir;
extern Gatefunc mex_mxsetlogical;
extern Gatefunc mex_mxsetm;
extern Gatefunc mex_mxsetn;
extern Gatefunc mex_mxsetname;
extern Gatefunc mex_mxsetpi;
extern Gatefunc mex_mxsetpr;
extern Gatefunc mex_mxcreatecellmatrix;
extern Gatefunc mex_mxcreatestructarray;
extern Gatefunc mex_mexputarray;
extern Gatefunc mex_mexputvariable;
extern Gatefunc mex_mexgetarray;
extern Gatefunc mex_mxsetfield;
extern Gatefunc mex_explore;
extern Gatefunc mex_phonebook;
extern Gatefunc mex_mxsetnzmax;
extern Gatefunc mex_mxcreatelogicalmatrix;
extern Gatefunc mex_mxcreatestructmatrix;
extern Gatefunc mex_sp2st;
static GenericTable Tab[]={
  {mex_gateway,mex_mxcreatesparse,"mxcreatesparse"},
  {mex_gateway,mex_mxgetnzmax,"mxgetnzmax"},
  {mex_gateway,mex_mxcalcsinglesubscript,"mxcalcsinglesubscript"},
  {mex_gateway,mex_mxcalcsinglesubscript1,"mxcalcsinglesubscript1"},
  {mex_gateway,mex_mxcalcsinglesubscript2,"mxcalcsinglesubscript2"},
  {mex_gateway,mex_mxcalloc,"mxcalloc"},
  {mex_gateway,mex_mxbool,"mxbool"},
  {mex_gateway,mex_mxshow,"mxshow"},
  {mex_gateway,mex_mxclearlogical,"mxclearlogical"},
  {mex_gateway,mex_mxcreatecellarray,"mxcreatecellarray"},
  {mex_gateway,mex_mxcreatechararray,"mxcreatechararray"},
  {mex_gateway,mex_mxcreatecharmatrix,"mxcreatecharmatrix"},
  {mex_gateway,mex_mxcreatecharmatrixfromstr,"mxcreatecharmatrixfromstr"},
  {mex_gateway,mex_mxcreatedoublematrix,"mxcreatedoublematrix"},
  {mex_gateway,mex_mxcreatenumericarray,"mxcreatenumericarray"},
  {mex_gateway,mex_mxcreatestring,"mxcreatestring"},
  {mex_gateway,mex_mxdestroyarray,"mxdestroyarray"},
  {mex_gateway,mex_mxgetcell,"mxgetcell"},
  {mex_gateway,mex_mxgetclassid,"mxgetclassid"},
  {mex_gateway,mex_mxgetclassname,"mxgetclassname"},
  {mex_gateway,mex_mxgetelementsize,"mxgetelementsize"},
  {mex_gateway,mex_mxgetfield,"mxgetfield"},
  {mex_gateway,mex_mxgetfieldnamebynumber,"mxgetfieldnamebynumber"},
  {mex_gateway,mex_mxgetfieldbynumber,"mxgetfieldbynumber"},
  {mex_gateway,mex_mxgetfieldnumber,"mxgetfieldnumber"},
  {mex_gateway,mex_mxgetinf,"mxgetinf"},
  {mex_gateway,mex_mxgetir,"mxgetir"},
  {mex_gateway,mex_mxgetjc,"mxgetjc"},
  {mex_gateway,mex_mxgetm,"mxgetm"},
  {mex_gateway,mex_mxgetn,"mxgetn"},
  {mex_gateway,mex_mxgetname,"mxgetname"},
  {mex_gateway,mex_mxgetnumberofdimension,"mxgetnumberofdimension"},
  {mex_gateway,mex_mxgetnumberofelements,"mxgetnumberofelements"},
  {mex_gateway,mex_mxgetnumberoffields,"mxgetnumberoffields"},
  {mex_gateway,mex_mxgetpi,"mxgetpi"},
  {mex_gateway,mex_mxgetpr,"mxgetpr"},
  {mex_gateway,mex_mxgetpr2,"mxgetpr2"},
  {mex_gateway,mex_mxgetscalar,"mxgetscalar"},
  {mex_gateway,mex_mxgetscalar2,"mxgetscalar2"},
  {mex_gateway,mex_mxgetstring,"mxgetstring"},
  {mex_gateway,mex_mxiscell,"mxiscell"},
  {mex_gateway,mex_mxischar,"mxischar"},
  {mex_gateway,mex_mxisclass,"mxisclass"},
  {mex_gateway,mex_mxiscomplex,"mxiscomplex"},
  {mex_gateway,mex_mxisempty,"mxisempty"},
  {mex_gateway,mex_mxisinf,"mxisinf"},
  {mex_gateway,mex_mxissparse,"mxissparse"},
  {mex_gateway,mex_mxmalloc,"mxmalloc"},
  {mex_gateway,mex_mxsetcell,"mxsetcell"},
  {mex_gateway,mex_mxsetdimensions,"mxsetdimensions"},
  {mex_gateway,mex_mxsetir,"mxsetir"},
  {mex_gateway,mex_mxsetlogical,"mxsetlogical"},
  {mex_gateway,mex_mxsetm,"mxsetm"},
  {mex_gateway,mex_mxsetn,"mxsetn"},
  {mex_gateway,mex_mxsetname,"mxsetname"},
  {mex_gateway,mex_mxsetpi,"mxsetpi"},
  {mex_gateway,mex_mxsetpr,"mxsetpr"},
  {mex_gateway,mex_mxcreatecellmatrix,"mxcreatecellmatrix"},
  {mex_gateway,mex_mxcreatestructarray,"mxcreatestructarray"},
  {mex_gateway,mex_mexputarray,"mexputarray"},
  {mex_gateway,mex_mexputvariable,"mexputvariable"},
  {mex_gateway,mex_mexgetarray,"mexgetarray"},
  {mex_gateway,mex_mxsetfield,"mxsetfield"},
  {mex_gateway,mex_explore,"explore"},
  {mex_gateway,mex_phonebook,"phonebook"},
  {mex_gateway,mex_mxsetnzmax,"mxsetnzmax"},
  {mex_gateway,mex_mxcreatelogicalmatrix,"mxcreatelogicalmatrix"},
  {mex_gateway,mex_mxcreatestructmatrix,"mxcreatestructmatrix"},
  {mex_gateway,mex_sp2st,"sp2st"},
};
 
int C2F(libtestmex)()
{
  Rhs = Max(0, Rhs);
  (*(Tab[Fin-1].f))(Tab[Fin-1].name,Tab[Fin-1].F);
  return 0;
}
