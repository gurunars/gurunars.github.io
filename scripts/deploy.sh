#!/usr/bin/env bash
# Publishes dist/ as the whole of the branch that GitHub Pages serves. The CI workflow runs it after the build.
#
# Takes from its environment: GITHUB_ACTOR and GITHUB_TOKEN.
set -euo pipefail
cd "$(dirname "$0")/.."

git config --global user.email "gurunars@gmail.com"
git config --global user.name "Anton Berezin"

mv ./dist /tmp
cd /tmp/dist

git init
git add .
git commit -am init
git push --force "https://${GITHUB_ACTOR}:${GITHUB_TOKEN}@github.com/gurunars/gurunars.github.io.git" master
