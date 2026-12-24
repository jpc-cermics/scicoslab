mode(-1);

path= get_absolute_file_path('buildmacros.sce');
path=strsubst(path,SCI,'SCI');
mprintf( ' %s\n', 'Building macros in ' + path );
genlib( 'lpsolve', path, %t );
clear path 
