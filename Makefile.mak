
SCIDIR=.
SCIDIR1=.

include Makefile.incl.mak 

minimum :: bin\scilex.exe macros bin\Wscilex.exe imp intersci
standard:: bin\scilex.exe macros bin\Wscilex.exe imp intersci 
all ::  modelicac bin\scilex.exe macros bin\Wscilex.exe MakeMexLib imp intersci Javasci man
allVC7 ::  modelicac bin\scilex.exe macros bin\Wscilex.exe MakeMexLib imp intersci Javasci xmlint check man

modelicac:
  Makesubdirs.bat modelicac

src:: 
	Makesubdirs.bat dumpexts
	Makesubdirs.bat src
	Makesubdirs.bat def

macros::
	Makesubdirs.bat macros

imp::
	Makesubdirs.bat imp

intersci::
	Makesubdirs.bat intersci

xmlint::
	Makesubdirs.bat xmlint

check::
	Makesubdirs.bat check

man::
	Makesubdirs.bat man 

tcl:: 
	Makesubdirs.bat tcl 

MakeMexLib::
	Makesubdirs.bat MakeMexLib

Javasci:
	Makesubdirs.bat Javasci

scitests:
	Makesubdirs.bat scitests

scitests-clean:
	Makesubdirs.bat scitests-clean

clean::
	Makesubdirs.bat src-clean
	Makesubdirs.bat macros-clean
	Makesubdirs.bat libs-clean
	Makesubdirs.bat man-clean
	Makesubdirs.bat modelicac-clean
	Makesubdirs.bat intersci-clean
	Makesubdirs.bat imp-clean
	Makesubdirs.bat xmlint-clean
	Makesubdirs.bat dumpexts-clean
  
distclean::
	Makesubdirs.bat src-distclean 
	Makesubdirs.bat macros-distclean 
	Makesubdirs.bat man-distclean 
	Makesubdirs.bat libs-distclean
	Makesubdirs.bat modelicac-distclean
	Makesubdirs.bat intersci-distclean
	Makesubdirs.bat imp-distclean
	Makesubdirs.bat xmlint-distclean
	Makesubdirs.bat dumpexts-distclean

# win32 
LIBRSCI = libs/system.lib libs/console.lib libs/interf.lib \
	libs/system2.lib libs/optim.lib \
	libs/integ.lib libs/control.lib src/control/fstair.obj \
	src/control/wexchn.obj src/control/wshrsl.obj \
	libs/scicos.lib libs/signal.lib \
	libs/poly.lib libs/calelm.lib libs/lapack.lib libs/slicot.lib \
	libs/graphics.lib \
	libs/sparse.lib libs/metanet.lib libs/os_specific.lib \
	libs/intersci.lib libs/wsci.lib libs/graphics.lib libs/menusX.lib \
	libs/fileio.lib libs/dcd.lib \
	libs/rand.lib libs/blas.lib libs/xdr.lib  \
	libs/gd.lib libs/int.lib libs/arpack.lib \
	libs/libf2c.lib libs/wintools.lib $(TCLSCI) 

LIBR = $(XAW_LOCAL_LIB) $(LIBRSCI) $(DLDLIB)

DEFAULTS = src/wsci/winmain.obj	\
	src/f2c/libf2c/main.obj \
	src/default/Ex-colnew.obj \
	src/default/Ex-corr.obj \
	src/default/Ex-feval.obj \
	src/default/Ex-fsolve.obj \
        src/default/Ex-lsqrsolve.obj \
	src/default/Ex-impl.obj \
	src/default/Ex-intg.obj \
	src/default/Ex-int2d.obj \
	src/default/Ex-int3d.obj \
	src/default/Ex-ode-more.obj \
	src/default/Ex-ode.obj\
	src/default/Ex-odedc.obj \
	src/default/Ex-optim.obj \
	src/default/Ex-schur.obj \
	src/default/Ex-fort.obj\
	src/default/Ex-dasrt.obj \
	src/default/Ex-dassl.obj \
	src/default/Ex-fbutn.obj \
	src/default/FTables.obj \
	src/default/mainwin95.obj \
	src/default/matusr.obj \
	src/default/matus2.obj \
	src/default/Funtab.obj \
	src/default/msgstxt.obj \
	src/default/scimem.obj \
	src/default/callinterf.obj \
	src/default/mexlib.obj

include config/Makefile.mak
