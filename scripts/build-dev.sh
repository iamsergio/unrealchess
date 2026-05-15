#!/bin/bash

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"/..

if [ -z "$UE_ROOT" ]; then
    echo "Error: UE_ROOT is not set"
    exit 1
fi

$UE_ROOT/Engine/Build/BatchFiles/Linux/Build.sh ChessEditor Linux Development \
    $(realpath ./Chess.uproject) -waitmutex
