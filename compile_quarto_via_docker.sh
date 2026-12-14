#!/bin/bash
# Render both decks (run.sh) inside the project container.
# Starts the container in the background (via run-interactive.sh) if it is
# not running yet, and leaves it running for the next compile; RStudio is
# then on http://localhost:8787. Stop it with: docker stop <container_name>
cd "$(dirname "$0")" || exit 1
. ./.myconfig.sh

if [[ "$(docker container inspect -f '{{.State.Running}}' "$container_name" 2>/dev/null)" != "true" ]]; then
  echo "Starting container $container_name from $dockerrepo:$tag"
  DOCKEREXTRA="$DOCKEREXTRA -d" ./run-interactive.sh "$tag" >/dev/null || exit 1
fi

# -it only when attached to a terminal; run as the host user so the
# output is not owned by root
tty=
[[ -t 0 && -t 1 ]] && tty=-it
docker exec $tty -u "$(id -u):$(id -g)" -w /home/rstudio/workspace "$container_name" ./run.sh
