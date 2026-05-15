#!/bin/bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"/..

rm -rf DerivedDataCache/
rm -rf Intermediate/
rm -rf Saved/StagedBuilds/
rm -rf Saved/Logs/
rm -rf Binaries/

rm -rf ~/.config/Epic/
rm -rf ~/.cache/UnrealEngine/
rm -rf ~/.cache/mesa_shader_cache
rm -rf $UE_ROOT/Engine/DerivedDataCache/

rm -rf Engine/Binaries/DotNET/UnrealBuildTool/*
rm -rf Engine/Intermediate/Build/DotNET/UnrealBuildTool
