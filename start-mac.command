#!/bin/bash
cd "$(dirname "$0")"
command -v node >/dev/null || { echo "Install Node.js LTS from https://nodejs.org then run again"; open https://nodejs.org/en/download; exit 1; }
corepack enable 2>/dev/null; command -v pnpm >/dev/null || npm install -g pnpm@9
[ -d node_modules ] || pnpm install
(sleep 6; open http://localhost:3000) &
pnpm dev
