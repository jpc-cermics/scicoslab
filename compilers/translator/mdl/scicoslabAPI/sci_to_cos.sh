#!/bin/sh

SCILAB="$HOME/src/scicoslab/scilab/bin/scilab"

SCI_FILE=$1
COS_FILE=${SCI_FILE%sci}cos

SCILAB_RUN_FILE=/tmp/run.sce

#SCICOSLAB_API="/usr/local/lib/scicoslab/mdl/scicoslab_api"
COMMAND_DIR_NAME=`dirname $0`
SCICOSLAB_API_DIR=`cd $COMMAND_DIR_NAME; pwd`

rm -f $SCILAB_RUN_FILE $COS_FILE

cat > $SCILAB_RUN_FILE <<EOF
  load("SCI/macros/scicos/lib");
  exec(loadpallibs, 1);
  options=default_options();
  %scicos_context=struct();

//  genlib("trancos","$SCICOSLAB_API_DIR",%t);
  load("$SCICOSLAB_API_DIR/lib");

  exec("$SCI_FILE",-1);
  [u,err]=mopen("$COS_FILE",'wb');
  scs_m=scsm;
  if execstr('save(u,scs_m,list())','errcatch')<>0 then
    warning(['Save error:';lasterror()])
  end
  mclose(u)
  quit

EOF

$SCILAB -nw -f $SCILAB_RUN_FILE
