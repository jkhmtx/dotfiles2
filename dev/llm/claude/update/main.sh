#!/usr/bin/env bash

set -euo pipefail

export DOTFILES_DIR="${DOTFILES_DIR}"

cd "${DOTFILES_DIR}"/dev/llm/claude

rm -rf node_modules package-lock.json

npm install --package-lock-only

npmjs=https://registry.npmjs.org/
firewall=https://firewall.drata.net/npm/
sed "s|${firewall}|${npmjs}|g" package-lock.json >package-lock.tmp.json
sed "s|${npmjs}|${firewall}|g" package-lock.tmp.json >package-lock.firewall.json
mv package-lock.tmp.json package-lock.json

version=$(jq -r '.packages["node_modules/@anthropic-ai/claude-code"].version' package-lock.json)
published=$(npm view @anthropic-ai/claude-code time --json | jq -r --arg v "${version}" '.[$v]')

path=src/schemas/json/claude-code-settings.json
rev=$(curl -fsSL "https://api.github.com/repos/SchemaStore/schemastore/commits?path=${path}&until=${published}&per_page=1" | jq -r '.[0].sha')
hash=$(nix store prefetch-file --json "https://raw.githubusercontent.com/SchemaStore/schemastore/${rev}/${path}" | jq -r .hash)

mkdir -p schema
echo "${rev}" >schema/COMMIT.txt
echo "${hash}" >schema/HASH.txt
