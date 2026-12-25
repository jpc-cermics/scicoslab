//Keep this loader file here
libcddmex_path=get_file_path('loader.sce');
functions='cddmex';
addinter(libcddmex_path+'/src/libcddmex.so','libcddmex_gateway',functions);
