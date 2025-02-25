#!/bin/sh
# Run this to remove all generated files
#           clean 
rm -rf src/.libs
rm -f src/*~ src/*.la src/*.o src/*.so src/*.a src/*.lo
rm -f src/loader.sce
rm -f src/Makelib
rm -f src/libglpkmex.c


