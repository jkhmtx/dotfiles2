#!/usr/bin/env bash

set -euo pipefail

export DOTFILES_DIR="${DOTFILES_DIR}"

cd "${DOTFILES_DIR}"/dev/llm/claude

rm -rf node_modules package-lock.json

npm install --package-lock-only
