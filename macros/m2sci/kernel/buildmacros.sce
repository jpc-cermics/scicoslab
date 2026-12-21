//------------------------------------
// Allan CORNET INRIA 2005
//------------------------------------
SCI=getenv('SCI'); 
TMPDIR=getenv('TMPDIR');
MSDOS=(getos()=='Windows');
stacksize(5000000);
//------------------------------------
genlib('m2skernellib','SCI/macros/m2sci/kernel');
//------------------------------------
