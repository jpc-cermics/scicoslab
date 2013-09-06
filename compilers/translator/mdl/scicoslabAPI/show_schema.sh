#!/bin/sh

NSP="nsp"
SIMPORT="../simport"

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

$SIMPORT -tl nsp -I $INC $FILE &&
rm -f $SCILAB_RUN_FILE &&
(
cat > $SCILAB_RUN_FILE <<EOF

  scif=file("rootname","$FILE")+".nsp";
  exec(scif);
  scicos(scsm);
  exit;
EOF
) &&
$NSP -f $CYGWIN$SCILAB_RUN_FILE
