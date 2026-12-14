#!/bin/bash
# Build the project image (name and tag from .myconfig.sh).
# Push with: ./build-docker.sh push
cd "$(dirname "$0")" || exit 1
. ./.myconfig.sh
docker build -t "$dockerrepo:$tag" . || exit 1
[[ "$1" == "push" ]] && docker push "$dockerrepo:$tag"
