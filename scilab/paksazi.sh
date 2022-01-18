#!/bin/sh -e
#
cd scicosc;
./configure
make
cp -p ./bin/paksazi.bin ../bin/paksazi.exe
make clean



