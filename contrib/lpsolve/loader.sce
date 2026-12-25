libsclpsolve_path=get_file_path('loader.sce');
addinter(libsclpsolve_path+'/src/libsclpsolve.'+ilib_unix_soname(),'libsclpsolve_gateway','sclpsolve');
load(libsclpsolve_path+'/macros/lib');
exec(libsclpsolve_path+'/man/lphelps.sce');
add_demo('lpsolve-demo',libsclpsolve_path+'/examples/lpdemo.sce');
