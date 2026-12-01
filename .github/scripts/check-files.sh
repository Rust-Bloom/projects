#!/usr/bin/env bash
# Checks that a member's pull request only touches her own folder and has no build output or personal files.
set -euo pipefail

case "$ASSOCIATION" in
  OWNER|MEMBER|COLLABORATOR)
    echo "Pull request from the Rust Bloom team. File check skipped."
    exit 0 ;;
esac

author_lc=$(printf '%s' "$AUTHOR" | tr '[:upper:]' '[:lower:]')
max_bytes=1048576
failed=0
reported=" "

while IFS=$'\t' read -r status path rest; do
  [ -z "${status:-}" ] && continue
  [ -n "${rest:-}" ] && path="$rest"
  path_lc=$(printf '%s' "$path" | tr '[:upper:]' '[:lower:]')

  case "$path_lc" in
    "$author_lc"/*) ;;
    *)
      echo "::error file=$path::This file is outside your folder. Please only add or change files inside $AUTHOR/"
      failed=1 ;;
  esac

  if [ "${status:0:1}" = "D" ]; then
    echo "::error file=$path::Please don't delete files in a pull request. Ask in #ask-anything if you need to remove something."
    failed=1
    continue
  fi

  # Report each unwanted folder once, not once per file inside it.
  for folder in target .vscode .idea .git; do
    case "/$path_lc/" in
      */"$folder"/*)
        root="${path%%/$folder/*}/$folder"
        case "$path" in "$folder"/*) root="$folder" ;; esac
        case "$reported" in *" $root "*) ;; *)
          reported="$reported$root "
          if [ "$folder" = target ]; then
            echo "::error file=$root::Please remove the folder $root. It's created by cargo build and doesn't belong in the repo."
          else
            echo "::error file=$root::Please remove the folder $root. It's an editor or system folder and doesn't belong in the repo."
          fi ;;
        esac
        failed=1
        continue 2 ;;
    esac
  done

  case "/$path_lc" in
    */.ds_store|*/thumbs.db|*/desktop.ini|*.swp)
      echo "::error file=$path::This is a system file. Please remove it from your pull request."
      failed=1
      continue ;;
  esac

  if [ -f "$path" ]; then
    size=$(wc -c < "$path")
    if [ "$size" -gt "$max_bytes" ]; then
      echo "::error file=$path::This file is larger than 1 MB. Your project only needs Cargo.toml and the src folder."
      failed=1
    fi
  fi
done < <(git diff --name-status "$BASE_SHA"..."$HEAD_SHA")

if [ "$failed" -ne 0 ]; then
  echo ""
  echo "Your folder should be named exactly like your GitHub username: $AUTHOR/"
  echo "See the README for the rules. Stuck? Ask in #ask-anything on Discord."
  exit 1
fi

echo "All files look good and are inside $AUTHOR/. Thank you!"
