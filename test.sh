#!/usr/bin/env bash
set -euo pipefail
export GOTOOLCHAIN=auto
case "$1" in
  4495) cd modules/collector-source
        go test -count=1 ./pkg/collector ./pkg/metric/... ./pkg/scrape ./pkg/util ;;
  4496) go test -count=1 ./pkg/mcp ;;
  *) exit 1 ;;
esac
