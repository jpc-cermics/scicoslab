#!/bin/sh

SCILAB="/home/ramin/scibin/wscilex.exe"

FILE=$1
DIR=`dirname $FILE`
INC=$DIR/../

SCILAB_RUN_FILE=/tmp/run.sce

#SCICOSLAB_API="/usr/local/lib/scicoslab/mdl/scicoslab_api"
COMMAND_DIR_NAME=`dirname $0`
SCICOSLAB_API_DIR=`cd $COMMAND_DIR_NAME; pwd`

PWD=`pwd`

echo $INC
$COMMAND_DIR_NAME/../driver/simport -I $INC $FILE

rm -f $SCILAB_RUN_FILE

cat > $SCILAB_RUN_FILE <<EOF
  load("SCI/macros/scicos/lib");
  exec(loadpallibs, 1);
  options=default_options();
  %scicos_context=struct();
  curd=pwd()
  cd("/cygwin/$SCICOSLAB_API_DIR");
  genlib("trancos","/cygwin/$SCICOSLAB_API_DIR",%t);
  load("lib");

  cd(curd);
  [pat,nom,jj]=fileparts("$FILE") 
  scif=pat+nom+".sci"
  exec(scif,-1);
  scicos(scsm);
EOF

$SCILAB -f /cygwin/$SCILAB_RUN_FILE
