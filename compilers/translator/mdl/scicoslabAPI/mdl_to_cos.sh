#!/bin/sh

# Create a .cos output from a .mdl source file using the mdl translator.

MDL_FILE=$1
SCI_FILE=${MDL_FILE%mdl}sci
COS_FILE=${SCI_FILE%sci}cos

simport ${MDL_FILE}

sci_to_cos.sh ${SCI_FILE}
