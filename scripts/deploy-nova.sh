#!/bin/bash
set -e
cd ~/Desktop/mulo
export VITE_BRAND=nova
echo "Building Nova (VITE_BRAND=nova)..."
npm run build
python3 scripts/patch-html.py
aws s3 sync dist/ s3://novaconnect-insure-frontend --delete --profile mulo --region af-south-1
aws cloudfront create-invalidation --distribution-id E1OQJJ4VD4GR6N --paths "/*" --profile mulo --region us-east-1
echo "Nova deployed."
unset VITE_BRAND
