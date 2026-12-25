#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="${SCRIPT_DIR}/bin/kswitch"
PREFIX="${PREFIX:-${HOME}/.local}"
DEST_DIR="${PREFIX}/bin"
DEST="${DEST_DIR}/kswitch"
MODE="copy"

usage() {
  cat <<EOF
Usage: $0 [--link] [--prefix DIR]

Options:
  --link        Symlink ${DEST} to ${SRC} instead of copying
  --prefix DIR  Install under DIR/bin (default: ~/.local)
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --link)
      MODE="link"
      shift
      ;;
    --prefix)
      [[ $# -ge 2 ]] || { echo "Error: --prefix requires a directory" >&2; exit 1; }
      PREFIX="$2"
      DEST_DIR="${PREFIX}/bin"
      DEST="${DEST_DIR}/kswitch"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

mkdir -p "${DEST_DIR}"
chmod +x "${SRC}"

if [[ "${MODE}" == "link" ]]; then
  ln -sfn "${SRC}" "${DEST}"
  echo "Linked ${DEST} -> ${SRC}"
else
  install -m 0755 "${SRC}" "${DEST}"
  echo "Installed ${DEST}"
fi

case ":${PATH}:" in
  *":${DEST_DIR}:"*) ;;
  *)
    echo "Note: ${DEST_DIR} is not currently in your PATH."
    ;;
esac
