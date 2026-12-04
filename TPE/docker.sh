#!/bin/bash
# Builds the image in Docker and leaves Image/x64BareBonesImage.qcow2 in this directory.
set -e
cd "$(dirname "$0")"

docker build . --tag so-tp2-builder
docker run --rm -v "${PWD}:/sources" so-tp2-builder
