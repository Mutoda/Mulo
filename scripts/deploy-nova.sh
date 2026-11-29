#!/bin/bash
set -e
cd ~/Desktop/mulo
ACCOUNT=$(aws sts get-caller-identity --profile mulo-sso --query Account --output text 2>/dev/null) || { aws sso login --sso-session mulo-org; ACCOUNT=$(aws sts get-caller-identity --profile mulo-sso --query Account --output text); }
[ "$ACCOUNT" = "040544895441" ] || { echo "Wrong AWS account: $ACCOUNT"; exit 1; }
export VITE_BRAND=nova
echo "Building Nova (VITE_BRAND=nova)..."
npm run build
python3 scripts/patch-html.py
aws s3 sync dist/ s3://novaconnect-insure-frontend --delete --profile mulo-sso --region af-south-1
aws cloudfront create-invalidation --distribution-id E1OQJJ4VD4GR6N --paths "/*" --profile mulo-sso --region us-east-1
echo "Nova deployed."
unset VITE_BRAND
