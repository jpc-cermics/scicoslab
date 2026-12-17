function [cc,fc]=findmingwcompiler()
// Copyright Enpc (Jean-Philippe Chancelier)
// GPL or Scilab Licence.
// look for a mingw-w64 gcc (and gfortran) usable at run time to build
// dynamic interfaces. Returns the names of the C and Fortran compilers or
// empty strings. The search is done in the following order:
// 1. the environment variables MINGW_CC and MINGW_FC if they are set,
// 2. gcc.exe in the directories of the PATH (mingw-w64 or MSYS2 installed
//    on the machine),
// 3. under wine (Scilab for Windows run on Linux), the gcc cross compiler
//    used to build Scilab (full name given by SCI_BUILD_CC and SCI_BUILD_FC).
  cc='';fc='';
  if ~MSDOS then return;end
  cc=getenv('MINGW_CC','');
  fc=getenv('MINGW_FC','');
  if cc<>'' then return;end
  pth=tokens(getenv('PATH',''),';');
  for i=1:size(pth,'*')
    d=stripblanks(pth(i));
    if d<>'' then
      if fileinfo(d+'\gcc.exe')<>[] then
	cc='gcc';
	if fileinfo(d+'\gfortran.exe')<>[] then fc='gfortran';end
	return;
      end
    end
  end
  if findcrosscompiler()=='gcc' then
    // the compilers used to build Scilab (SCI_BUILD_CC and SCI_BUILD_FC are
    // set at startup) are not in the PATH of the linux programs launched
    // from wine, we use their full names.
    cc=getenv('SCI_BUILD_CC','x86_64-w64-mingw32-gcc');
    fc=getenv('SCI_BUILD_FC','x86_64-w64-mingw32-gfortran');
  end
endfunction
