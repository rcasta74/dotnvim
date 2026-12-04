vim.pack.add({
  { src = vim.g.local_plugin .. "fzf-lua", version = "local" },
})

require("fzf-lua").setup({
  defaults = {
    formatter = { "path.filename_first", 2 },
  },
})

