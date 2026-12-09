#!/usr/bin/env bash
# Downloads the smart-camera models into www/models/ so the app works with no internet.
# Runs on GitHub Actions (not on your laptop).
set -u
dl() {
  local base="$1" dir="$2"
  mkdir -p "$dir"
  curl -fsSL --retry 3 "$base/model.json" -o "$dir/model.json" || return 1
  for f in $(jq -r '.weightsManifest[].paths[]' "$dir/model.json"); do
    curl -fsSL --retry 3 "$base/$f" -o "$dir/$f" || return 1
  done
  echo "OK: $dir ($(du -sh "$dir" | cut -f1))"
}
dl https://storage.googleapis.com/tfjs-models/savedmodel/ssdlite_mobilenet_v2 www/models/coco \
  || echo "::warning::Could not download object model. The app will try online, or use Place here."
dl https://storage.googleapis.com/tfjs-models/tfjs/mobilenet_v1_0.25_224 www/models/mobilenet \
  || echo "::warning::Could not download teach model. Teach the Camera will need internet."
