#!/usr/bin/env bash
set -e

DIR="$(dirname "$(realpath "$0")")"
# read package name and version from the typst.toml 
read -r NAME VER <<< "$(python3 -c 'import sys, tomllib; p = tomllib.load(open(sys.argv[1], "rb"))["package"]; print(p["name"], p["version"])' "$DIR/typst.toml")"

mkdir -p ~/.local/share/typst/packages/local/"$NAME" && ln -sfn "$DIR" ~/.local/share/typst/packages/local/"$NAME"/"$VER"

