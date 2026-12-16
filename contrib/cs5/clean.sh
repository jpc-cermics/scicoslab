#!/bin/sh
find . -name *.o -delete
find . -name *.a -delete
find . -name *.lo -delete
find . -name *.la -delete
find . -name *.lai -delete
find . -name *.so -delete
find . -name *.libs -delete
find . -name *~ -delete
rm -f src/loader.sce
rm -f src/Makelib
rm -f metanet/*.bin
rm -f metanet/names
rm -f metanet/lib
rm -f macros/*.bin
rm -f macros/names
rm -f macros/lib
rm -f macros/genlib
rm -f metanet/genlib

