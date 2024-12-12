#!/bin/sh
# Run this to remove all generated files
#           clean 
rm -f -r .libs
find . \( -name '*.la' \) -exec \rm -f -r {} \;
find . \( -name '*.lo' \) -exec \rm -f -r {} \;
find . \( -name '*.o' -o -name '*.so' -o -name '*.a' \)  -exec \rm -f {} \;
rm -f *~
rm -f loader.sce
rm -f Makelib


