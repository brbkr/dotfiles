vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.scrolloff = 4

vim.opt.tabstop = 8
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false

vim.opt.backup = false

vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true
-- vim.cmd("colorscheme base16-default-dark")
-- vim.cmd("colorscheme base16-grayscale-light")

vim.opt.visualbell = false

-- Use 'gx' to open an item under the cursor in the default application
vim.g.netrw_browsex_viewer = "xdg-open"

-- C++ indent rules
vim.api.nvim_create_autocmd({ "FileType" }, {
    pattern = "cpp",
    callback = function(ev)
	vim.o.shiftwidth = 8;
	vim.o.softtabstop = 8;
    end
})

-- NIX typically uses 2-space indents
vim.api.nvim_create_autocmd({ "FileType" }, {
    pattern = "nix",
    callback = function(ev)
	vim.o.shiftwidth = 2;
	vim.o.softtabstop = 2;
    end
})

-- Perforce commit messages need real tabs
vim.api.nvim_create_autocmd({ "BufEnter" }, {
    pattern = '/tmp/tmp.[0-9]*.[0-9]*.[0-9]*',
    callback = function(ev)
	vim.o.filetype = 'perforce';
    end
})
vim.api.nvim_create_autocmd({ "FileType" }, {
    pattern = "perforce",
    callback = function(ev)
	vim.o.shiftwidth = 8;
	vim.o.softtabstop = 0;
	vim.o.expandtab = false;
    end
})

-- Keymaps
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Must disable netrw before any plugin/rtp setup to prevent VimEnter autocommand errors
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Primary config here (NFS). Derived data: nvim() in ~/.bashrc + cache/state in ~/.bash_profile_local.
require("config.paths")
require("config.ghost")
require("config.lazy")
require("config.options")
require("config.autocmds")
require("config.keymaps")
