#!/bin/bash
set -e
cd ~/Desktop/mulo
unset VITE_BRAND
echo "Building Mulo (VITE_BRAND is unset)..."
npm run build
aws s3 sync dist/ s3://mulo-frontend-prod --delete --profile mulo --region af-south-1
aws cloudfront create-invalidation --distribution-id E2N21VHW21TNNY --paths "/*" --profile mulo --region af-south-1
echo "Mulo deployed."
