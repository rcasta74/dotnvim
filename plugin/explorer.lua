vim.pack.add({
  { src = vim.g.local_plugin .. "nui.nvim", version = "local" },
  { src = vim.g.local_plugin .. "plenary.nvim", version = "local" },
  { src = vim.g.local_plugin .. "neo-tree.nvim", version = "local" },
})

require("neo-tree").setup({
  filesystem = {
    group_empty_dirs = true,
    scan_mode = "deep",
  },
  commands = {
    toggle_group_empty_dir = function(state)
      state.group_empty_dir = not state.group_empty_dir
      require("neo-tree.sources.manager").refresh(state.name)
    end
  }
})
