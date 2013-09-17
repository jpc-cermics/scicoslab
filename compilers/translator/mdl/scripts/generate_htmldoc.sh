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

# $Id: Makefile 5953 2013-09-16 08:42:04Z weis $

DUMPFILE=/tmp/dump
if [ -z "$HTMLDIR" ]
then
    HTMLDIR=autodoc/html
fi

function adddir {
    new=-1
    for d in ${dirlist[@]}
    do
    	if [ $d = $1 ]
    	then
	    return
    	fi
    done
    dirlist[${#dirlist[@]}]=$1
}

echo "generating file list"
files=$(find . -type f -name \*.cmi)

dirlist=()
for file in $files;
do
    dir=$(dirname $file)
    adddir $dir
done

dirs=
for d in ${dirlist[@]}
do
    if [ -z "$dirs" ]
    then
	dirs="-I $d"
    else
	dirs="$dirs -I $d"
    fi
done

rm -f $DUMPFILE
for file in $files;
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
