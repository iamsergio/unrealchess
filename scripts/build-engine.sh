#!/bin/bash

set -e

SETUP=false

for arg in "$@"; do
    case "$arg" in
        --setup) SETUP=true ;;
        --help)
            echo "Usage: $0 [--setup] [--help]"
            echo ""
            echo "Options:"
            echo "  --setup   Run Setup.sh before building"
            echo "  --help    Show this help message"
            exit 0
            ;;
    esac
done

if [ -z "$UE_ROOT" ]; then
    echo "Error: UE_ROOT is not set"
    exit 1
fi

cd $UE_ROOT

if $SETUP; then
    ./Setup.sh -exclude=Android -exclude=Win64 -exclude=Win32 --force
fi


./GenerateProjectFiles.sh -VSCode -Makefile

make -j$(nproc) ShaderCompileWorker
make -j$(nproc) UnrealPak UnrealLightmass
make -j10 UnrealEditor
