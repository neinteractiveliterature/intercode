#!/bin/sh
# Sets up a framework-mode build (yarn build:framework) so that Rails can serve it: the shell goes to a copy with the
# assets host substituted for same-origin assets (see substituteAssetsHost.sh), and the hashed files go to public/assets,
# where Rails serves them. Run it again after every build; it replaces what it made before, including all of
# public/assets, which nothing else uses.
#
# Rails may be serving from those directories while this runs (bin/entrypoint.sh calls it for anything started in the
# container, including a console on a running machine), so it never empties them in place. Everything is built in
# sibling directories first. If the result is identical to what is already there, that is left completely alone;
# otherwise each directory is swapped in with two renames, rather than deleted and then recopied.
#
# Usage: prepareStaticShell.sh [build-dir] [shell-dir] [assets-host]
#   build-dir    the build's client directory (default build/framework/client)
#   shell-dir    where to put the shell (default tmp/static-shell)
#   assets-host  where browsers load the hashed files from, as in ASSETS_HOST (default none: the app's own domain)
#
# Then start Rails (or run the system tests) with STATIC_SHELL_DIR set to the shell directory, which this prints.
set -eu

root="$(cd "$(dirname "$0")/.." && pwd)"
build="${1:-$root/build/framework/client}"
shell="${2:-$root/tmp/static-shell}"
assets_host="${3:-}"

if [ ! -f "$build/index.html" ]; then
  echo "prepareStaticShell.sh: no $build/index.html; run yarn build:framework first" >&2
  exit 1
fi

# Replaces the directory $2 with the directory $1 (a sibling of it, so they are on the same filesystem), unless $2
# already has identical contents, in which case $2 is not touched at all. Otherwise $2 is only ever absent for the
# instant between the two renames.
replace_dir() {
  new="$1"
  target="$2"

  if [ -d "$target" ] && diff -r "$new" "$target" > /dev/null 2>&1; then
    rm -rf "$new"
  elif [ -e "$target" ]; then
    old="$target.old.$$"
    mv "$target" "$old"
    mv "$new" "$target"
    rm -rf "$old"
  else
    mv "$new" "$target"
  fi
}

tmp_shell="$shell.new.$$"
tmp_assets="$root/public/assets.new.$$"
trap 'rm -rf "$tmp_shell" "$tmp_assets"' EXIT

rm -rf "$tmp_shell" "$tmp_assets"
mkdir -p "$tmp_shell" "$tmp_assets"
cp -a "$build/." "$tmp_shell/"
"$root/script/substituteAssetsHost.sh" "$tmp_shell" "$assets_host"
cp -a "$tmp_shell/assets/." "$tmp_assets/"

# The hashed files go first, so that a new shell never refers to ones that are not there yet
replace_dir "$tmp_assets" "$root/public/assets"
replace_dir "$tmp_shell" "$shell"

echo "STATIC_SHELL_DIR=$(cd "$shell" && pwd)"
