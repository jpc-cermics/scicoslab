#!/bin/sh
#------------------
find . \( -name '*.o' -o -name '*.so' -o -name '*.a' \)  -exec \rm -f {} \;
find . \( -name '*.bin' -o -name '*.la' -o -name '*.lo' \)  -exec \rm -f  {} \;
find . \( -name '*.X' -o -name '*.save' \)  -exec \rm -f  {} \;
find . \( -name 'TAGS' -o -name '.#*' \)  -exec \rm -f  {} \;
rm -f -r .libs
rm -f *~
rm -f mexscilab.c
rm -f Makelib
