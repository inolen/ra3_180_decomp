#!/usr/bin/env bash

set -ex

ARCHIVE=$PWD/assets/quake3-1.32b-source.zip
SDKDIR=$PWD/ra3-sdk

if ! [ -f $SDKDIR/README.txt ]; then
  mkdir -p $SDKDIR

  if ! [ -d $SDKDIR/quake3-1.32b ]; then
    unzip -d $SDKDIR $ARCHIVE
  fi

  mv $SDKDIR/quake3-1.32b/* $SDKDIR

  if [ -d $SDKDIR/quake3-1.32b ]; then
    rmdir $SDKDIR/quake3-1.32b
  fi
fi
