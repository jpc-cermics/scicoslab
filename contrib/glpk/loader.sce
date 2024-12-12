libglpkmex_path=get_file_path('loader.sce');
functions='glpkmex';
addinter(libglpkmex_path+'/src/libglpkmex.so','libglpkmex',functions);
getf(SCI+'/contrib/glpk/macros/glpk.sci');
