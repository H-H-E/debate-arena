#!/bin/bash
set -e
echo '🦞 Deploying Poiesis Pete to Vercel...'
if ! command -v vercel &> /dev/null; then
  echo 'Installing Vercel CLI...'
  npm i -g vercel
fi
cd "$(dirname "$0")"
vercel --prod
echo '✅ Deployed!'
