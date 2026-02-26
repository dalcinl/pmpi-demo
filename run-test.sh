#!/bin/bash

if [[ "$(uname -s)" == "Darwin" ]]; then
    SO=dylib
    LD_PRELOAD=DYLD_INSERT_LIBRARIES
else
    SO=so
    LD_PRELOAD=LD_PRELOAD
fi

set -x

./prog.exe

./prog_prof.exe

env "$LD_PRELOAD=libprof.$SO" ./prog.exe

