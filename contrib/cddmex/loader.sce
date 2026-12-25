//Keep this loader file here
libcddmex_path=get_file_path('loader.sce');
functions='cddmex';
addinter(libcddmex_path+'/src/libcddmex.'+ilib_unix_soname(),'libcddmex_gateway',functions);
