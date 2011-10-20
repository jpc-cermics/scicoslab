#!/bin/sh

FILE=$1

SCILAB_RUN_FILE=/tmp/run.sce

#SCICOSLAB_API="/usr/local/lib/scicoslab/mdl/scicoslab_api"
SCICOSLAB_API_DIR=`dir_name $0`

PWD=`pwd`

rm -f $SCILAB_RUN_FILE

echo <<EOF
  load("SCI/macros/scicos/lib");
  exec(loadpallibs, 1);
  options=default_options();
  %scicos_context=struct();

//  cd($SCICOSLAB_API_DIR);
  genlib("trancos",$SCICOSLAB_API_DIR,%t);
  load("$SCICOSLAB_API_DIR/lib");

//  cd $PWD;
  exec($FILE,-1);
  scicos(scsm);
EOF
> $SCILAB_RUN_FILE

scilab -f $SCILAB_RUN_FILE
