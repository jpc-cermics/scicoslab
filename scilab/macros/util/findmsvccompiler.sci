//-----------------------------------------------------------------------------
// Allan CORNET
// INRIA 2005
//-----------------------------------------------------------------------------

function MSCompiler=findmsvccompiler()
  MSCompiler='unknown'; // default value
  if MSDOS then
    // 2015 community
    name = 'Software\Microsoft\VisualStudio\14.0\Setup\VS'; // vs
    MSCompiler=check_msvc_product('msvc140',name);
    if ~isempty(MSCompiler); return;end

    name = 'Software\Microsoft\VCExpress\12.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc120express',name);
    if ~isempty(MSCompiler); return;end

    name= 'Software\Microsoft\VisualStudio\12.0\Setup\VS'
    MSCompiler=check_msvc_product('msvc120pro',name);
    if ~isempty(MSCompiler); return;end

    name= 'Software\Microsoft\VCExpress\11.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc110express',name);
    if ~isempty(MSCompiler); return;end

    name = 'Software\Microsoft\VisualStudio\11.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc110pro',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual 2010 express
    name = 'Software\Microsoft\VCExpress\10.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc100express',name);
    if ~isempty(MSCompiler); return;end

    name = 'Software\Microsoft\VisualStudio\10.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc100pro',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual 2008 express
    name = 'Software\Microsoft\VCExpress\9.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc90express',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual 2008 Studio
    name = 'Software\Microsoft\VisualStudio\9.0\Setup\VS\Std';
    MSCompiler=check_msvc_product('msvc90std',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual 2008 Studio Professional
    name = 'Software\Microsoft\VisualStudio\9.0\Setup\VS\Pro';
    MSCompiler=check_msvc_product('msvc90pro',name);
    if ~isempty(MSCompiler); return;end

    name = 'Software\Microsoft\VisualStudio\9.0\Setup\VS\Pro';
    MSCompiler=check_msvc_product('msvc90pro',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual 2005 Studio Professional
    name = 'Software\Microsoft\VisualStudio\8.0\Setup\VS\Pro';
    MSCompiler=check_msvc_product('msvc80pro',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual 2005 Studio Standard
    name = 'Software\Microsoft\VisualStudio\8.0\Setup\VS\Std';
    MSCompiler=check_msvc_product('msvc80std',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual Studio .NET 2003
    name = 'SOFTWARE\Microsoft\VisualStudio\7.1\Setup\VC';
    MSCompiler=check_msvc_product('msvc71',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual Studio .NET 2002
    name = 'SOFTWARE\Microsoft\VisualStudio\7.0\Setup\VC';
    MSCompiler=check_msvc_product('msvc70',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual C++ Express 9.0
    name = 'Software\Microsoft\VCExpress\9.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc90express',name);
    if ~isempty(MSCompiler) then
      name = 'Software\Microsoft\MicrosoftSDK\InstalledSDKs\D2FF9F89-8AA2-4373-8A31-C838BF4DBBE1';
      ierr1=execstr("rep=winqueryreg(''HKEY_LOCAL_MACHINE'',name,''Install Dir'');","errcatch");
      name = 'Software\Microsoft\MicrosoftSDK\InstalledSDKs\8F9E5EF3-A9A5-491B-A889-C58EFFECE8B3'
      ierr2=execstr("rep=winqueryreg(''HKEY_LOCAL_MACHINE'',name,''Install Dir'');","errcatch");
      name = 'Software\Microsoft\Microsoft SDKs\Windows';
      ierr3=execstr("rep=winqueryreg(''HKEY_LOCAL_MACHINE'',name,''CurrentInstallFolder'');","errcatch");
      if ( (ierr1 == 0) | (ierr2 == 0) | (ierr3 == 0) ) then
        return;
      else
        printf('\nWarning : Microsoft Visual C++ 2008 Express Edition has been detected,\n");
	printf('but not Microsoft Platform SDK for Windows Server 2003 R2 or more.\n");
	printf('Please install this SDK if you want to use dynamic link with scilab.\n');
        lasterror(%T); // The error message is cleared
      end
    else
      lasterror(%T); // The error message is cleared
    end

    // Microsoft Visual C++ Express 8.0
    name = 'Software\Microsoft\VCExpress\8.0\Setup\VS';
    MSCompiler=check_msvc_product('msvc80express',name);
    if ~isempty(MSCompiler) then
      name = 'Software\Microsoft\MicrosoftSDK\InstalledSDKs\D2FF9F89-8AA2-4373-8A31-C838BF4DBBE1';
      ierr1=execstr("rep=winqueryreg(''HKEY_LOCAL_MACHINE'',name,''Install Dir'');","errcatch");
      name = 'Software\Microsoft\MicrosoftSDK\InstalledSDKs\8F9E5EF3-A9A5-491B-A889-C58EFFECE8B3';
      ierr2=execstr("rep=winqueryreg(''HKEY_LOCAL_MACHINE'',name,''Install Dir'');","errcatch");
      name = 'Software\Microsoft\Microsoft SDKs\Windows';
      ierr3=execstr("rep=winqueryreg(''HKEY_LOCAL_MACHINE'',name,''CurrentInstallFolder'');","errcatch");
      if ( (ierr1 == 0) | (ierr2 == 0) | (ierr3 == 0) ) then
        return;
      else
        printf('\nWarning: Microsoft Visual C++ 2005 Express Edition has been detected,\n");
	printf('but not Microsoft Platform SDK for Windows Server 2003 R2 or more.\n");
	printf('Please install this SDK if you want to use dynamic link with scilab.\n');
        lasterror(%T); // The error message is cleared
      end
    else
      lasterror(%T); // The error message is cleared
    end

    // Microsoft Visual Studio 6
    name = 'SOFTWARE\Microsoft\DevStudio\6.0\Products\Microsoft Visual C++';
    MSCompiler=check_msvc_product('msvc60',name);
    if ~isempty(MSCompiler); return;end

    // Microsoft Visual Studio 5
    name =  'SOFTWARE\Microsoft\DevStudio\5.0\Directories';
    MSCompiler=check_msvc_product('msvc50',name);
    if ~isempty(MSCompiler); return;end

    // Not found
    MSCompiler='unknown';
  else // MSDOS
    MSCompiler='unknown'; // unknown
  end
endfunction

function [msvc_compiler]=check_msvc_product(rep,name)
  ierr=execstr("rep1=winqueryreg(''HKEY_LOCAL_MACHINE'',name,''ProductDir'');","errcatch");
  if (ierr == 0) then
    msvc_compiler=rep;
  else
    lasterror(%T);
    msvc_compiler='';
  end
endfunction
