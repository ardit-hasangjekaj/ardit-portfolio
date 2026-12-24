#!/bin/sh
# Netlify runs this on every deploy. The full videos are stored in small pieces
# in video-parts/ (GitHub does not accept big files); this joins them again.
set -e
mkdir -p PORTFOLIO_V6/videos
for first in video-parts/*.mp4.00; do
  name=$(basename "$first" .00)
  cat video-parts/"$name".* > PORTFOLIO_V6/videos/"$name"
done
ls -l PORTFOLIO_V6/videos
