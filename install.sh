#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="${SCRIPT_DIR}/bin/kswitch"
PREFIX="${PREFIX:-${HOME}/.local}"
DEST_DIR="${PREFIX}/bin"
DEST="${DEST_DIR}/kswitch"
MODE="copy"
WITH_COMPLETIONS=1

usage() {
  cat <<EOF
Usage: $0 [--link] [--prefix DIR] [--no-completions]

Options:
  --link            Symlink ${DEST} to ${SRC} instead of copying
  --prefix DIR      Install under DIR/bin (default: ~/.local)
  --no-completions  Skip installing shell completions (fish/bash/zsh)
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
    --no-completions)
      WITH_COMPLETIONS=0
      shift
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

if [[ "${WITH_COMPLETIONS}" -eq 1 ]]; then
  FISH_DIR="${HOME}/.config/fish/completions"
  BASH_DIR="${XDG_DATA_HOME:-${HOME}/.local/share}/bash-completion/completions"
  ZSH_DIR="${XDG_DATA_HOME:-${HOME}/.local/share}/zsh/site-functions"
  mkdir -p "${FISH_DIR}" "${BASH_DIR}" "${ZSH_DIR}"

  if [[ "${MODE}" == "link" ]]; then
    ln -sfn "${SCRIPT_DIR}/completions/kswitch.fish" "${FISH_DIR}/kswitch.fish"
    ln -sfn "${SCRIPT_DIR}/completions/kswitch.bash" "${BASH_DIR}/kswitch"
    ln -sfn "${SCRIPT_DIR}/completions/_kswitch" "${ZSH_DIR}/_kswitch"
  else
    install -m 0644 "${SCRIPT_DIR}/completions/kswitch.fish" "${FISH_DIR}/kswitch.fish"
    install -m 0644 "${SCRIPT_DIR}/completions/kswitch.bash" "${BASH_DIR}/kswitch"
    install -m 0644 "${SCRIPT_DIR}/completions/_kswitch" "${ZSH_DIR}/_kswitch"
  fi
  echo "Installed completions for fish, bash, and zsh."
fi

case ":${PATH}:" in
  *":${DEST_DIR}:"*) ;;
  *)
    echo "Note: ${DEST_DIR} is not currently in your PATH."
    ;;
esac
