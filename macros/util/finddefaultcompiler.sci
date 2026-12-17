function res=finddefaultcompiler()
// Copyright Enpc (Jean-Philippe Chancelier)
// GPL or Scilab Licence.
// compiler to be used to build dynamic interfaces, returned value is
// the value for the variable COMPILER:
// 'mingw' : a mingw-w64 gcc has been found (see findmingwcompiler)
// 'VC++'  : a Microsoft Visual C++ compiler has been found
// 'unknown' : no compiler found
// On Windows the environment variable SCI_COMPILER can be used to force
// the value. When not on Windows COMPILER (the compiler used to build
// Scilab) is returned.
  if ~MSDOS then res=BUILD_COMPILER;return;end
  res=getenv('SCI_COMPILER','');
  if res<>'' then return;end
  cc=findmingwcompiler();
  if cc<>'' then
    res='mingw';
  elseif findmsvccompiler()<>'unknown' then
    res='VC++';
  else
    res='unknown';
  end
endfunction
