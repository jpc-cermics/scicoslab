#!/bin/sh

#######################################################################
#                                                                     #
#                           Simport                                   #
#                                                                     #
#          Clement Franchini, INRIA Rocquencourt                      #
#                                                                     #
#  Copyright 2013-2013,                                               #
#  Institut National de Recherche en Informatique et en Automatique.  #
#  All rights reserved.                                               #
#                                                                     #
#  This file is distributed under the terms of the BSD License.       #
#                                                                     #
#######################################################################

# $Id$

DUMPFILE=/tmp/dump
if [ -z "$HTMLDIR" ]
then
    HTMLDIR=autodoc/html
fi

dirs="-I ./dast -I ./inheritance -I ./matlab/parsing -I ./matlab/translating"
dirs="$dirs -I ./genr_block -I ./split -I ./parsing -I ./embedded -I ./derive"
dirs="$dirs -I ./translation -I ./driver -I ./configuration -I ./basics"
dirs="$dirs -I ./compiler"

rm -f $DUMPFILE
for file in $(find . -type f -name '*.cmi');
do
    if [ -r $DUMPFILE ]
    then
	arg="-load $DUMPFILE"
    else
	arg=
    fi
    ml=${file%.*}.ml
    mli=${ml}i
    if [ -f $mli ]
    then
	docfile=$mli
    else
	docfile=$ml
    fi
    echo "generating doc of $docfile"
    ocamldoc $dirs $arg -sort -dump $DUMPFILE $docfile ||
    exit 1
done

echo "merging doc"
mkdir -p $HTMLDIR
rm -Rf $HTMLDIR/*
ocamldoc -load $DUMPFILE -html -d $HTMLDIR
rm -f $DUMPFILE
