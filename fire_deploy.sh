#!/usr/bin/env bash
set -e
TAG="golden-harbor-golden-anchor"
LIB="leather-lantern.a"
URL="https://github.com/steadyfincha/bronzebannerkit/releases/download/${TAG}/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -std=c++17 -pthread -O2 -o app main.cpp "$LIB" && ./app
