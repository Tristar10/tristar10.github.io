#!/usr/bin/env bash
# Build the site inside WSL so it can be previewed before it is pushed.
# Set QUICK=1 to skip image resizing and minifying (seconds instead of minutes).
# From Windows: wsl -d Ubuntu-24.04 bash bin/preview.sh          (build only)
#               wsl -d Ubuntu-24.04 bash bin/preview.sh serve    (build, then http://localhost:4000)
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
work="$HOME/site-preview"
src="$work/src"
mkdir -p "$src"
# Work on a copy in the Linux filesystem: much faster, and no build files land in the repo.
rsync -a --delete --exclude .git --exclude node_modules --exclude _site --exclude .jekyll-cache \
  --exclude .bundle --exclude Gemfile --exclude Gemfile.lock "$repo/" "$src/"
# Node replaces mini_racer here, because mini_racer does not compile on this Ubuntu.
grep -v mini_racer "$repo/Gemfile" > "$src/Gemfile"
[ -f "$src/Gemfile.lock" ] || cp "$repo/Gemfile.lock" "$src/Gemfile.lock"
cd "$src"
bundle config set --local path "$work/gems" >/dev/null
bundle install --quiet
config=_config.yml
export JEKYLL_ENV=production
if [ "${QUICK:-}" = "1" ]; then
  # Skip image resizing and minifying: pages look the same, but load the full-size originals.
  export JEKYLL_ENV=development
  printf 'imagemagick:\n  enabled: false\n' > /tmp/preview-quick.yml
  config=_config.yml,/tmp/preview-quick.yml
fi
bundle exec jekyll build --config "$config"
if [ "${1:-}" = "serve" ]; then
  cd _site && exec ruby -run -e httpd . -p 4000
fi
