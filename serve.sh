#!/bin/bash

# Run Jekyll in Docker with live reload
# Usage: ./serve.sh
# Requires Docker to be installed and running
# Site will be available at http://localhost:4000

docker run --rm -it \
  --volume="$PWD:/srv/jekyll" \
  --volume="$PWD/vendor/bundle:/usr/local/bundle" \
  --publish="4000:4000" \
  jekyll/jekyll:4 \
  jekyll serve --host 0.0.0.0 --livereload --incremental