@echo off
rem This file is used by findmsvccompiler: it looks for Visual C++ (2017 or
rem more recent) with vswhere, runs vcvars64.bat and prints the environment.
rem It always exits with 0: the caller checks VCINSTALLDIR.
rem vswhere is run from its directory: the path contains spaces and quoting
rem it inside "for /f" is not reliable
set "VSDIR="
pushd "%ProgramFiles(x86)%\Microsoft Visual Studio\Installer" 2>nul
if errorlevel 1 exit /b 0
for /f "usebackq delims=" %%i in (`vswhere.exe -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "VSDIR=%%i"
popd
if not defined VSDIR exit /b 0
if not exist "%VSDIR%\VC\Auxiliary\Build\vcvars64.bat" exit /b 0
call "%VSDIR%\VC\Auxiliary\Build\vcvars64.bat" >nul
set
exit /b 0
