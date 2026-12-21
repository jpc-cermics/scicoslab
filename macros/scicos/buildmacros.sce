//------------------------------------
// Allan CORNET INRIA 2005
//------------------------------------
SCI=getenv('SCI'); 
TMPDIR=getenv('TMPDIR');
MSDOS=(getos()=='Windows');
//------------------------------------
stacksize(5000000);
exec('SCI/macros/util/isdir.sci');
genlib('scicoslib','SCI/macros/scicos');
//------------------------------------

