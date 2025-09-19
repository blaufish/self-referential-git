#!/bin/bash

GUESS="be31337"
FIRST=$(git rev-parse HEAD | grep -o '^..')
LAST=$(git rev-parse HEAD | grep -o '......................................$')

if git rev-parse HEAD | grep $GUESS
then
	echo "Success allready: "
	git rev-parse HEAD
	exit
fi

rm -- hack.msg hack.msg.4 hack.msg.trunc hack.msg.zlib

./self.py .git/objects/$FIRST/$LAST $GUESS hack.msg hack.msg.zlib

set -x

SHA=$(shasum hack.msg | awk '{print $1}' )
FIRST=$(shasum hack.msg | awk '{print $1}' | grep -o '^..')
LAST=$(shasum hack.msg | awk '{print $1}' | grep -o '......................................$')

git rev-parse HEAD
mkdir -p ".git/objects/$FIRST"
file hack.msg.zlib
cp -- hack.msg.zlib ".git/objects/$FIRST/$LAST"

set -e
git cat-file -p "$SHA"

shasum hack.msg > .git/HEAD
git rev-parse HEAD
