#!/usr/bin/env bash
# Builds every Rust project in the member's folder.
set -uo pipefail

case "$ASSOCIATION" in
  OWNER|MEMBER|COLLABORATOR)
    echo "Pull request from the Rust Bloom team. Build skipped."
    exit 0 ;;
esac

folder=$(find . -mindepth 1 -maxdepth 1 -type d -iname "$AUTHOR" | head -n 1)
if [ -z "$folder" ]; then
  echo "::error::No folder named $AUTHOR/ found. Your folder must be named exactly like your GitHub username."
  exit 1
fi

manifests=$(find "$folder" -name Cargo.toml -not -path "*/target/*" | sort)
if [ -z "$manifests" ]; then
  echo "::error::No Cargo.toml found in $AUTHOR/. Each project needs a Cargo.toml file and a src folder."
  exit 1
fi

failed=0
while IFS= read -r manifest; do
  project=$(dirname "$manifest")
  echo "::group::Building $project"
  if cargo build --quiet --manifest-path "$manifest"; then
    echo "::endgroup::"
    echo "$project builds. Nice work!"
  else
    echo "::endgroup::"
    echo "::error file=$manifest::$project doesn't build yet. Open the 'Building $project' section above to see the compiler's message. Fix it in your fork and commit again, and this check will run again."
    failed=1
  fi
done <<< "$manifests"

exit "$failed"
