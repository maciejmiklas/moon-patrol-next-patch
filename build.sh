#!/bin/bash
# Builds the patch for the Next: build/MoonPatrolPatch.nex (needs sjasmplus).
cd "$(dirname "$0")" || exit 1
mkdir -p build || exit 1
cd src && sjasmplus main.asm --zxnext=cspect --outprefix=../build/ --sym=../build/MoonPatrolPatch.sym
