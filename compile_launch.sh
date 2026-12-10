#!/usr/bin/env bash
set -e
TAG="bright-cedar-golden-canyon"
LIB="fenced-well.a"
URL="https://github.com/bieniekalanna/coastalaxlelab/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -O2 -pthread -std=c++17 main.cpp "$LIB" -o app && ./app
