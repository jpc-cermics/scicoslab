//-----------------------------------------------------------------------------
// Allan CORNET
// INRIA 2005
//-----------------------------------------------------------------------------

function bOK=configure_msvc()
// set the environment variables of Visual C++ (see findmsvccompiler)
  bOK=%F;
  if ~MSDOS then return; end;
  [msvc,name,bOK]=findmsvccompiler();
endfunction
