#!/bin/bash

if response=$(curl -fsS https://ipinfo.io); then
  if [[ "${1:-}" == "-v" ]]; then
    jq '.' <<< "$response"
  else
    jq -r '"\(.city)/\(.country)"' <<< "$response"
  fi
else
  echo "Failed to lookup"
fi
