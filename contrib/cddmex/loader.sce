//Keep this loader file here
libcddmex_path=get_file_path('loader.sce');
link(libcddmex_path+'/src/libcdd/libcdd.so');
functions='cddmex';
addinter(libcddmex_path+'/src/libcddmex.so','libcddmex',functions);
