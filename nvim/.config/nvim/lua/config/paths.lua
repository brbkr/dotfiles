-- Path layout (grid / NFS home):
--
-- Primary (NFS, same everywhere):
--   ~/.config/nvim          — config (init.lua, lazy specs)
--   ~/.local/share/nvim     — legacy; ignored when ~/bin/nvim wrapper is used
--
-- Derived (SCRATCH, reproducible; lazy/treesitter re-fetch if missing):
--   /SCRATCH/jtb/nvim-data/nvim   — stdpath("data") via ~/bin/nvim
--   …/lazy/                     — plugin clones (Lazy sync)
--   …/site/parser/              — treesitter .so
--
-- Already on SCRATCH via ~/.bash_profile_local:
--   XDG_STATE_HOME  → lazy bytecode cache, shada
--   XDG_CACHE_HOME
--
-- No migration: first nvim on a host runs `:Lazy sync` and builds derived tree locally.

local M = {}

---@return string
function M.treesitter_install_dir()
  return vim.fs.normalize(vim.fn.stdpath("data") .. "/site")
end

--- True when stdpath("data") is on NFS (depot binary without ~/bin/nvim wrapper).
function M.data_on_nfs()
  local data = vim.fn.stdpath("data")
  return data:find("^/remote") ~= nil or data:find("^/net") ~= nil
end

return M
