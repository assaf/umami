#!/bin/bash
# Deploy this fork to the linked Vercel project: apply pending database
# migrations against production, then build and deploy to production.
set -euo pipefail

cd "$(dirname "$0")/.."

vercel env run -e production -- pnpm db:migrate
vercel deploy --prod
