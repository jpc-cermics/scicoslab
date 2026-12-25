libglpkmex_path=get_file_path('loader.sce');
functions='glpkmex';
addinter(libglpkmex_path+'/src/libglpkmex.'+ilib_unix_soname(),'libglpkmex_gateway',functions);
getf(SCI+'/contrib/glpk/macros/glpk.sci');
