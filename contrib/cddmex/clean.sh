#!/bin/sh
find . -name *.o -delete
find . -name *.a -delete
find . -name *.lo -delete
find . -name *.la -delete
find . -name *.lai -delete
find . -name *.so -delete
find . -name *~ -delete
rm -f src/libcdd/loader.sce
rm -f src/libcdd/Makelib
rm -rf src/libcdd/.libs
rm -f src/loader.sce
rm -f src/Makelib
rm -f src/libcddmex.c
rm -rf src/.libs




