#!/usr/bin/env bash
# Profile Neovim startup. Source ~/.bashrc (nvim function) + login profile (cache/state).
set -euo pipefail
LOG="${1:-/tmp/nvim-startup.log}"
echo "XDG_CACHE_HOME=${XDG_CACHE_HOME:-<default>}"
echo "XDG_STATE_HOME=${XDG_STATE_HOME:-<default>}"
echo "XDG_DATA_HOME (global)=${XDG_DATA_HOME:-<unset>}"
echo "nvim data dir: $(nvim --headless -es '+lua print(vim.fn.stdpath("data"))' '+qa' 2>/dev/null || echo '?')"
echo "  (expect /SCRATCH/jtb/nvim-data/nvim when nvim() wrapper is active)"
echo ""
/usr/bin/time -f 'wall clock: %e sec' nvim --startuptime "$LOG" -c 'qa'
echo ""
echo "=== Slowest lines (tail) ==="
tail -30 "$LOG"
