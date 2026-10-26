return {
  {
    "stevearc/oil.nvim",
    lazy = false,
    keys = {
      {
        "<leader>je",
        function()
          require("oil").open()
        end,
        desc = "Open file explorer (oil)",
      },
    },
    config = function()
      require("oil").setup({
        default_file_explorer = true,
        view_options = { show_hidden = true },
      })
    end,
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "find (fzf)" },
        { "<leader>p", group = "perforce" },
        { "<leader>j", group = "jump / files" },
        { "gr", group = "LSP (when attached)" },
      },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
    },
  },
}
