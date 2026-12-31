#!/bin/bash

unzip -p "$1" \
  | sed -n '/DSH_RUNTIME_LOCKFILE_BEGIN/,/DSH_RUNTIME_LOCKFILE_END/{s/^.*DSH_RUNTIME_LOCKFILE|//p}' \
  | tr -d '\r' \
  > ../runtime-pnpm-lock.yaml
