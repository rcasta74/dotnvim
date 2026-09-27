vim.pack.add({
  { src = vim.g.local_plugin .. "friendly-snippets", version = "local" },
  { src = vim.g.local_plugin .. "blink.cmp", version = "local" },
})

require("blink.cmp").setup({
  keymap = {
    preset = "enter",
    ['<Tab>'] = { 'select_next', 'fallback' },
    ['<S-Tab>'] = { 'select_prev', 'fallback' },
    ['<C-Right>'] = { 'snippet_forward', 'fallback' },
    ['<C-Left>'] = { 'snippet_backward', 'fallback' },
  },
  cmdline = {
    keymap = {
      ["<Right>"] = false,
      ["<Left>"] = false,
    },
    completion = {
      list = { selection = { preselect = false } },
      menu = {
        auto_show = function(ctx)
          return vim.fn.getcmdtype() == ":"
        end,
      },
    },
  },
  completion = {
    -- The keyword should only match against the text before
    keyword = { range = "prefix" },
    list = {
      selection = {
        preselect = function(ctx) return not require('blink.cmp').snippet_active({ direction = 1 }) end
      },
    },
    menu = {
      -- Use treesitter to highlight the label text for the given list of sources
      draw = {
        treesitter = { "lsp" },
      },
    },
    trigger = { show_on_trigger_character = true },
    documentation = { auto_show = true, auto_show_delay_ms = 500 },
  },

  -- Signature help when typing
  signature = { enabled = true },
})
