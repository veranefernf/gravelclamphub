#!/usr/bin/env bash
set -e
TAG="frosty-canyon-bright-canyon"
LIB="north-pantry.a"
wget -q --tries=3 --timeout=15 "https://github.com/veranefernf/gravelclamphub/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ -o app -pthread -std=c++17 -O2 main.cpp "$LIB" && ./app
