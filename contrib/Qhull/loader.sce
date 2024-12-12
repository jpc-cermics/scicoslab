scilab_functions=[... 
"qhull";
                 ]; 
      
LIBPATH=SCI+"/contrib/Qhull/src/";
addinter(LIBPATH+"libqhull.so","libqhull_gateway",scilab_functions)
