local paths = require("config.paths")

return {
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    build = ":TSUpdate",
    config = function()
      local cargo_bin = vim.fs.joinpath(vim.env.HOME, ".cargo", "bin")
      if vim.fn.isdirectory(cargo_bin) == 1 and not vim.env.PATH:find(cargo_bin, 1, true) then
        vim.env.PATH = cargo_bin .. ":" .. vim.env.PATH
      end

      local install_dir = paths.treesitter_install_dir()
      require("nvim-treesitter").setup({ install_dir = install_dir })

      if vim.fn.executable("tree-sitter") ~= 1 then
        vim.notify(
          "tree-sitter CLI not on PATH — run :checkhealth nvim-treesitter",
          vim.log.levels.WARN
        )
      end
    end,
  },
}
