#!/usr/bin/env bash
set -e
TAG="calm-comet-cosmic-delta"
LIB="clove-ingot.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/papevebrook/gosimpleaxiom/releases/download/${TAG}/${LIB}"
g++ main.cpp gentle_signal_ops.cpp "$LIB" -std=c++17 -pthread -O2 -o app && ./app
