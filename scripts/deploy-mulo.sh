#!/bin/bash
set -e
cd ~/Desktop/mulo
ACCOUNT=$(aws sts get-caller-identity --profile mulo-sso --query Account --output text 2>/dev/null) || { aws sso login --sso-session mulo-org; ACCOUNT=$(aws sts get-caller-identity --profile mulo-sso --query Account --output text); }
[ "$ACCOUNT" = "040544895441" ] || { echo "Wrong AWS account: $ACCOUNT"; exit 1; }
unset VITE_BRAND
echo "Building Mulo (VITE_BRAND is unset)..."
npm run build
aws s3 sync dist/ s3://mulo-frontend-prod --delete --profile mulo-sso --region af-south-1
aws cloudfront create-invalidation --distribution-id E2N21VHW21TNNY --paths "/*" --profile mulo-sso --region af-south-1
echo "Mulo deployed."
