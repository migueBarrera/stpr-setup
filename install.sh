#!/usr/bin/env sh
#
# stpr-setup installer
#
# Installs the `stpr-setup` skill (Skeleton-Template-Plan-Review) into a
# project, or globally for OpenCode.
#
# Usage:
#   ./install.sh                 # install into the current directory's project
#   ./install.sh <target-dir>    # install into a specific project
#   ./install.sh --global         # install into ~/.agents/skills (all projects)
#
# Or as a one-liner from a project root:
#   curl -fsSL https://raw.githubusercontent.com/migueBarrera/stpr-setup/main/install.sh | sh
#
set -eu

REPO="migueBarrera/stpr-setup"
BRANCH="${STPR_SETUP_BRANCH:-main}"
SKILL_ID="stpr-setup"

mode="project"
target="."

if [ "${1:-}" = "--global" ] || [ "${1:-}" = "-g" ]; then
  mode="global"
elif [ $# -ge 1 ]; then
  target="$1"
  [ -d "$target" ] || { echo "error: target directory '$target' does not exist" >&2; exit 1; }
fi

# Resolve the skill source: local clone if run from the repo, download otherwise
script_dir=$(CDPATH="" cd -- "$(dirname -- "$0")" && pwd)
tmp_dir=""

if [ -f "$script_dir/.agents/skills/$SKILL_ID/SKILL.md" ]; then
  src="$script_dir/.agents/skills/$SKILL_ID"
else
  command -v curl >/dev/null 2>&1 || { echo "error: curl is required to download the skill" >&2; exit 1; }
  tmp_dir=$(mktemp -d)
  trap 'rm -rf "$tmp_dir"' EXIT
  echo "Downloading $REPO ($BRANCH)..."
  curl -fsSL "https://github.com/$REPO/archive/refs/heads/$BRANCH.tar.gz" \
    | tar -xz -C "$tmp_dir"
  # GitHub tarballs extract to a single "<repo>-<branch>" directory
  extract_dir=$(find "$tmp_dir" -mindepth 1 -maxdepth 1 -type d | head -n 1)
  [ -n "$extract_dir" ] || { echo "error: could not extract the downloaded archive" >&2; exit 1; }
  src="$extract_dir/.agents/skills/$SKILL_ID"
fi

if [ "$mode" = "global" ]; then
  dest="$HOME/.agents/skills/$SKILL_ID"
else
  dest="$target/.agents/skills/$SKILL_ID"
fi

mkdir -p "$(dirname "$dest")"
if [ -d "$dest" ]; then
  echo "Replacing existing install at $dest"
  rm -rf "$dest"
fi
cp -R "$src" "$dest"

echo "Installed: $dest"
if [ "$mode" = "global" ]; then
  echo "The skill is now available in every OpenCode session."
else
  echo "The skill is available when working in: $target"
fi
echo "Try: \"Set up STPR in this project\" / \"Monta STPR en este proyecto\""
