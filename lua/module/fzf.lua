vim.pack.add({
  { src = vim.g.local_plugin .. "fzf-lua", version = "local" },
})

require("fzf-lua").setup({ "border-fused" }, {
  winopts = {
    height = 0.85,
    width = 0.85,
    row = 0.35,
    col = 0.5,
    border = "rounded",
  },

  keymap = {
    builtin = {
      ["<Esc>"] = "hide",
      ["<C-c>"] = "abort",
    },
  },

  lsp = {
    code_actions = {
      winopts = {
        height = 0.50,
        width = 0.70,
      },
    },
  },
})

