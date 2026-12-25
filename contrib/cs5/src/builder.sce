// generates the gateway libCS.c and the export file libCS.def
// used by the Makefile, must be run from this directory
// compilation is done by the Makefile

// table of (scilab_name,interface-name) 
// for fortran coded interface use 'C2F(name)'

funciones=['Costo';'DH';'FBPV';'Flujo';'FlujoT';'simplify';'qksp'];
table =[funciones, 'i'+funciones];

ilib_gen_gateway('libCS',table)

// export file for Windows
def=['LIBRARY    libCS.dll';
     'EXPORTS';
     ascii(9)+[table(:,2);table(:,1);'libCS_']];
if mgetl('libCS.def') <> def then mputl(def,'libCS.def'), end
