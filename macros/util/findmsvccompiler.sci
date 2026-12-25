//-----------------------------------------------------------------------------
// Allan CORNET
// INRIA 2005
//-----------------------------------------------------------------------------

function [MSCompiler,name,configured]=findmsvccompiler()
// MSCompiler: a nickname for the compiler: 'msvc140' (the v14x toolsets of
//             Visual 2017 and more recent) or 'unknown'
// name: the Visual installation directory
// configured:  %t if succeded in setting env variables for x64
// Visual is searched with vswhere (see bin/vc.bat)

  MSCompiler='unknown';
  name='unknown';
  configured=%f;
  if ~MSDOS then return;end

  // nothing to do if the environment is already set for x64 (previous call
  // or Scilab launched from a "x64 Native Tools" command prompt)
  if getenv('VCINSTALLDIR','')=='' | getenv('VSCMD_ARG_TGT_ARCH','')<>'x64' then
    pf=getenv('ProgramFiles(x86)','');
    vswhere=pf+'\Microsoft Visual Studio\Installer\vswhere.exe';
    if pf=='' | fileinfo(vswhere)==[] then return;end
    S=unix_g('""'+pathconvert(SCI+'/bin/vc.bat',%f,%f,'w')+'""');
    // the names of the environment variables are not case sensitive
    vars=['INCLUDE';'LIB';'LIBPATH';'Path';'DevEnvDir';'VCINSTALLDIR';
	  'VCToolsInstallDir';'VSINSTALLDIR';'WindowsSdkDir';
	  'VSCMD_ARG_TGT_ARCH'];
    for i=1:size(vars,'*')
      tag=convstr(vars(i),'u')+'=';
      ntag=length(tag);
      for j=1:size(S,'*')
	if convstr(part(S(j),1:ntag),'u')==tag then
	  setenv(vars(i),part(S(j),(ntag+1):length(S(j))));
	  break;
	end
      end
    end
  end

  if getenv('VCINSTALLDIR','')<>'' & getenv('VSCMD_ARG_TGT_ARCH','')=='x64' then
    MSCompiler='msvc140';
    name=getenv('VSINSTALLDIR','unknown');
    configured=%t;
  end
endfunction
