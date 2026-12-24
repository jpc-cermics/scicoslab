// used by Make.lib to build the macros of the current directory.
// scilab is started with -ns, thus we define here what buildmacros.sce needs.
// (a file is used since the -e argument of scilab has a limited length).
SCI=getenv('SCI');
TMPDIR=getenv('TMPDIR');
MSDOS=(getos()=='Windows');
// buildmacros.sce replaces SCI by 'SCI' in the path returned by
// get_absolute_file_path, which has its symbolic links resolved:
// SCI must be resolved in the same way.
here=pwd();chdir(SCI);SCI=pwd();chdir(here);clear here
load('SCI/macros/util/lib');
load('SCI/macros/percent/lib');
exec('buildmacros.sce');
