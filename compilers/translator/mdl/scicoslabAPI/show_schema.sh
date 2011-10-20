#!/bin/sh

SCILAB="$HOME/src/scicoslab/scilab/bin/scilab"

FILE=$1

SCILAB_RUN_FILE=/tmp/run.sce

#SCICOSLAB_API="/usr/local/lib/scicoslab/mdl/scicoslab_api"
COMMAND_DIR_NAME=`dirname $0`
SCICOSLAB_API_DIR=`cd $COMMAND_DIR_NAME; pwd`

PWD=`pwd`

rm -f $SCILAB_RUN_FILE

cat > $SCILAB_RUN_FILE <<EOF
  load("SCI/macros/scicos/lib");
  exec(loadpallibs, 1);
  options=default_options();
  %scicos_context=struct();

//  cd($SCICOSLAB_API_DIR);
  genlib("trancos","$SCICOSLAB_API_DIR",%t);
  load("$SCICOSLAB_API_DIR/lib");

//  cd $PWD;
  exec("$FILE",-1);
  scicos(scsm);
EOF

$SCILAB -f $SCILAB_RUN_FILE
