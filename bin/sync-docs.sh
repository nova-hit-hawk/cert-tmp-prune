#!/usr/bin/env bash
# configured for cert-tmp-prune (nova-hit-hawk)
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
