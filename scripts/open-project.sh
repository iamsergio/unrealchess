#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"/..

export SDL_VIDEODRIVER=x11

$UE_ROOT/Engine/Binaries/Linux/UnrealEditor \
    $(realpath ./Chess.uproject) -vulkan -sm5
