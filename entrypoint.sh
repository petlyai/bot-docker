#!/bin/bash
if [ "$#" -eq 0 ]; then
  echo "entrypoint: nothing to run — the command comes from the docker run invocation" >&2
  exit 2
fi

exec "$@"
