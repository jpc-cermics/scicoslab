scilab_functions=[... 
"qhull";
                 ]; 
      
LIBPATH=SCI+"/contrib/Qhull/src/";
addinter(LIBPATH+"libqhull."+ilib_unix_soname(),"libqhull_gateway",scilab_functions)
add_demo('qhull-demo',SCI+'/contrib/Qhull/qhull-demo.sce');
exec(SCI+'/contrib/Qhull/lowerhull.sci');
