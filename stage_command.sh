#!/usr/bin/env bash
set -e
LIB="fixed-parka.a"
TAG="eager-anchor-crimson-anchor"
REPO="orlamafieldr/libboldsheen"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --retry 3 -fsSL --max-time 180 --connect-timeout 15 -o "$LIB" "$URL"
g++ -pthread -std=c++17 -O2 -o app main.cpp "$LIB" && ./app
