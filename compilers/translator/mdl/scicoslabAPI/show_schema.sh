#!/bin/sh

SCILAB="scilab"

CYGWIN="/cygwin/"
CYGWIN=""

FILE=$1
DIR=`dirname $0`
INC=$DIR/../test_data/

SCILAB_RUN_FILE=/tmp/run.sce

COMMAND_DIR_NAME=`dirname $0`
SCICOSLAB_API_DIR=`cd $COMMAND_DIR_NAME; pwd`

PWD=`pwd`

echo "Includes are found in $INC";

$COMMAND_DIR_NAME/../driver/simport -I $INC $FILE &&
rm -f $SCILAB_RUN_FILE &&
(
cat > $SCILAB_RUN_FILE <<EOF
  load("SCI/macros/scicos/lib");
  exec(loadpallibs, 1);
  options=default_options();
  %scicos_context=struct();
  curd=pwd();
  cd("$CYGWIN$SCICOSLAB_API_DIR");
  genlib("trancos","$CYGWIN$SCICOSLAB_API_DIR",%t);
  load("lib");

  cd(curd);
  [pat,nom,jj]=fileparts("$FILE")
  scif=pat+nom+".sci";
  exec(scif,-1);
  scicos(scsm);
  quit;
EOF
) &&
$SCILAB -f $CYGWIN$SCILAB_RUN_FILE
