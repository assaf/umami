#!/bin/bash
# Vercel build for this fork: the upstream pipeline, except packages build
# through the pinned pnpm (the bare `pnpm` on Vercel is 10.x, engines wants
# 12.3.4) and the app builds via the local next binary for the same reason.
set -e
npm-run-all check:env build:db check:db build:tracker build:recorder build:geo build:openapi
npx --yes pnpm@12.3.4 --filter "./packages/**" -r build
./node_modules/.bin/next build --turbo
