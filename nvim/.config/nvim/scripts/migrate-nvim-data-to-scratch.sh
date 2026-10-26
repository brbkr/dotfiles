#!/usr/bin/env bash
# OPTIONAL — usually not needed.
#
# Lazy and treesitter can repopulate derived data on SCRATCH without copying
# from NFS. Use this only once if you want to avoid re-downloading plugins
# (e.g. slow network) and your /SCRATCH/jtb is shared across the grid.
#
# Normal workflow: source ~/.bashrc, run nvim, let `:Lazy sync` populate
# /SCRATCH/jtb/nvim-data/nvim/lazy on each host (or shared scratch) as needed.
set -euo pipefail

echo "This script is optional. Press Ctrl-C to cancel, Enter to continue..."
read -r

SRC="${HOME}/.local/share/nvim"
DEST=/SCRATCH/jtb/nvim-data/nvim

[[ -d /SCRATCH/jtb ]] || { echo "/SCRATCH/jtb not available" >&2; exit 1; }
mkdir -p "$(dirname "$DEST")"

if [[ -d "$DEST/lazy" ]] && [[ -n "$(ls -A "$DEST/lazy" 2>/dev/null)" ]]; then
  echo "Already populated: $DEST/lazy"
  exit 0
fi

rsync -a --info=progress2 "$SRC/" "$DEST/"
echo "Done. Use the nvim() function from ~/.bashrc (not bare command nvim)."
