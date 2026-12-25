#!/usr/bin/env bash
set -euo pipefail

PREFIX="${PREFIX:-${HOME}/.local}"
DEST="${PREFIX}/bin/kswitch"

if [[ "${1:-}" == "--prefix" ]]; then
  [[ $# -ge 2 ]] || { echo "Error: --prefix requires a directory" >&2; exit 1; }
  PREFIX="$2"
  DEST="${PREFIX}/bin/kswitch"
fi

if [[ -e "${DEST}" || -L "${DEST}" ]]; then
  rm -f "${DEST}"
  echo "Removed ${DEST}"
else
  echo "${DEST} is not installed."
fi
