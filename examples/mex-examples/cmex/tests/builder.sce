// This is the builder.sce 
// must be run from this directory 

ilib_name  = 'libtestmex' 		// interface library name 

// objects files (but do not give mexfiles here)

files = [];

// other libs needed for linking (must be shared library names)

libs  = [] 				

// table of (scilab_name,interface-name or mexfile-name, type) 
table=[...
'mxcreatesparse','mxcreatesparse','cmex';
'mxgetnzmax','mxgetnzmax','cmex';
'mxcalcsinglesubscript','mxcalcsinglesubscript','cmex';
'mxcalcsinglesubscript1','mxcalcsinglesubscript1','cmex';
'mxcalcsinglesubscript2','mxcalcsinglesubscript2','cmex';
'mxcalloc','mxcalloc','cmex';
'mxbool','mxbool','cmex';
'mxshow','mxshow','cmex';
'mxclearlogical','mxclearlogical','cmex';
'mxcreatecellarray','mxcreatecellarray','cmex';
'mxcreatechararray','mxcreatechararray','cmex';
'mxcreatecharmatrix','mxcreatecharmatrix','cmex';
'mxcreatecharmatrixfromstr','mxcreatecharmatrixfromstr','cmex';
'mxcreatedoublematrix','mxcreatedoublematrix','cmex';
'mxcreatenumericarray','mxcreatenumericarray','cmex';
'mxcreatestring','mxcreatestring','cmex';
'mxdestroyarray','mxdestroyarray','cmex';
'mxgetcell','mxgetcell','cmex';
'mxgetclassid','mxgetclassid','cmex';
'mxgetclassname','mxgetclassname','cmex';
'mxgetelementsize','mxgetelementsize','cmex';
'mxgetfield','mxgetfield','cmex';
'mxgetfieldnamebynumber','mxgetfieldnamebynumber','cmex';
'mxgetfieldbynumber','mxgetfieldbynumber','cmex';
'mxgetfieldnumber','mxgetfieldnumber','cmex';
'mxgetinf','mxgetinf','cmex';
'mxgetir','mxgetir','cmex';
'mxgetjc','mxgetjc','cmex';
'mxgetm','mxgetm','cmex';
'mxgetn','mxgetn','cmex';
'mxgetname','mxgetname','cmex';
'mxgetnumberofdimension','mxgetnumberofdimension','cmex';
'mxgetnumberofelements','mxgetnumberofelements','cmex';
'mxgetnumberoffields','mxgetnumberoffields','cmex';
'mxgetpi','mxgetpi','cmex';
'mxgetpr','mxgetpr','cmex';
'mxgetpr2','mxgetpr2','cmex';
'mxgetscalar','mxgetscalar','cmex';
'mxgetscalar2','mxgetscalar2','cmex';
'mxgetstring','mxgetstring','cmex';
'mxiscell','mxiscell','cmex';
'mxischar','mxischar','cmex';
'mxisclass','mxisclass','cmex';
'mxiscomplex','mxiscomplex','cmex';
'mxisempty','mxisempty','cmex';
'mxisinf','mxisinf','cmex';
'mxissparse','mxissparse','cmex';
'mxmalloc','mxmalloc','cmex';
'mxsetcell','mxsetcell','cmex';
'mxsetdimensions','mxsetdimensions','cmex';
'mxsetir','mxsetir','cmex';
'mxsetlogical','mxsetlogical','cmex';
'mxsetm','mxsetm','cmex';
'mxsetn','mxsetn','cmex';
'mxsetname','mxsetname','cmex';
'mxsetpi','mxsetpi','cmex';
'mxsetpr','mxsetpr','cmex';
'mxcreatecellmatrix','mxcreatecellmatrix','cmex';
'mxcreatestructarray','mxcreatestructarray','cmex';
'mexputarray','mexputarray','cmex';
'mexputvariable','mexputvariable','cmex';
'mexgetarray','mexgetarray','cmex';
'mxsetfield','mxsetfield','cmex';
'explore','explore','cmex';
'phonebook','phonebook','cmex';
'mxsetnzmax', 'mxsetnzmax','cmex';
'mxcreatelogicalmatrix','mxcreatelogicalmatrix','cmex';
'mxcreatestructmatrix','mxcreatestructmatrix','cmex';
'sp2st', 'sp2st','cmex'];

//'mxsetallocfcns','mxsetallocfcns','cmex';
//'mxsetnzmax','mxsetnzmax','cmex';
//'mxgetnzmax','mxgetnzmax','cmex';



ldflags = "";
cflags = "-g";
fflags = "";

// do not modify below 
// ----------------------------------------------
ilib_mex_build(ilib_name,table,files,libs,'Makelib',ldflags,cflags,fflags)



