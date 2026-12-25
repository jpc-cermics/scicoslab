libglpkmex_path=get_file_path('loader.sce');
functions='glpkmex';
addinter(libglpkmex_path+'/src/libglpkmex.so','libglpkmex_gateway',functions);
getf(SCI+'/contrib/glpk/macros/glpk.sci');
