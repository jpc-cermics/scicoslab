// example.sci and qptest.sci are demo scripts, not macros.
// qpng.sci is left out: it uses the octave syntax varargin{i}.
mode(-1);

path= get_absolute_file_path('buildmacros.sce');
path=strsubst(path,SCI,'SCI');
mprintf( ' %s\n', 'Building macros in ' + path );
genlib( 'glpklib', path, %t,%f,['glpk.sci';'qpsolng.sci'] );
clear path 
