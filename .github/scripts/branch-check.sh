#!/bin/bash
# Enforces branch merge order: dev -> stg/qa -> main

set -e

echo "Base branch: $BASE_BRANCH"
echo "Head branch: $HEAD_BRANCH"

if [ "$BASE_BRANCH" = "main" ]; then
  if [ "$HEAD_BRANCH" != "stg" ] && [ "$HEAD_BRANCH" != "qa" ]; then
    echo "ERROR: Only stg or qa branches can be merged into main."
    echo "Please merge your feature into dev -> stg/qa -> main."
    exit 1
  fi
fi

if [ "$BASE_BRANCH" = "stg" ] || [ "$BASE_BRANCH" = "qa" ]; then
  if [ "$HEAD_BRANCH" = "main" ]; then
    echo "ERROR: Cannot merge main into stg or qa."
    exit 1
  fi
fi

echo "Branch merge order check passed."
