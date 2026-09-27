vim.pack.add({
  { src = vim.g.local_plugin .. "indent-blankline.nvim", version = "local" },
})

require("ibl").setup({
    indent = {
        char = "¦",
    },
})

