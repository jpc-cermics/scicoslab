#!/bin/sh -e
#
cd scicosc;
./configure
make
cp -p ./bin/paksazi ../bin/paksazi.exe
make clean



