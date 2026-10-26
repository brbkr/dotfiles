return {
  {
    "junegunn/fzf",
    build = "./install --bin",
    cmd = { "Files", "Buffers", "Colors", "Rg", "Ag", "GFiles", "Lines" },
    init = function()
      vim.g.fzf_layout = { down = "~40%" }
    end,
  },
  {
    "junegunn/fzf.vim",
    dependencies = { "junegunn/fzf" },
    cmd = { "Files", "Buffers", "Colors", "Rg", "Ag", "GFiles", "Lines" },
  },
}
