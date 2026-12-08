#!/bin/sh
# One-time setup for contributors: enables the commit hooks and the commit message template.
set -e
cd "$(git rev-parse --show-toplevel)"
git config core.hooksPath .githooks
git config commit.template .gitmessage
echo "Git hooks and commit message template enabled for this clone."
