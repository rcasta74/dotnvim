local opt = vim.opt

_G.title = function()
  local cwd = vim.fn.getcwd()
  local base_cwd = vim.fn.fnamemodify(cwd, ":t")
  local result = vim.fn.systemlist({
    "git", "-C", cwd, "branch", "--show-current",
  })

  if vim.v.shell_error ~= 0 or not result[1] or result[1] == "" then
    return base_cwd
  end

  return base_cwd .. " | " .. result[1]
end

-- opt.autowrite = true -- Enable auto write
opt.backup = true
opt.backupdir = vim.fn.stdpath('state') .. '/backup'
opt.clipboard = "unnamedplus" -- Sync with system clipboard
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 2 -- Hide * markup for bold and italic, but not markers with substitutions
opt.confirm = true -- Confirm to save changes before exiting modified buffer
opt.cursorline = true -- Enable highlighting of the current line
opt.dir = vim.fn.stdpath('state') .. '/swap'
opt.expandtab = true -- Use spaces instead of tabs
opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = ".",
  foldsep = " ",
  diff = "╱",
  eob = " ",
  vert = "|",
}
opt.foldlevel = 99
opt.foldmethod = "indent"
-- opt.foldtext = ""
-- opt.formatexpr = "v:lua.LazyVim.format.formatexpr()"
-- opt.formatoptions = "jcroqlnt" -- tcqj
-- opt.grepformat = "%f:%l:%c:%m"
-- opt.grepprg = "rg --vimgrep"
opt.hlsearch = false -- do not highlight matches
opt.ignorecase = true -- Ignore case
opt.incsearch = true -- search as characters are entered
-- opt.inccommand = "nosplit" -- preview incremental substitute
-- opt.jumpoptions = "view"
opt.laststatus = 3 -- global statusline
opt.linebreak = true -- Wrap lines at convenient points
-- opt.list = true -- Show some invisible characters (tabs...
opt.listchars = {
  tab = "→ ",
  eol = "↵",
  trail = "·",
  extends = "↷",
  precedes = "↶",
}
opt.mouse = "" -- Disable mouse mode
opt.number = true -- Print line number
opt.pumblend = 10 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup
-- opt.relativenumber = true -- Relative line numbers
opt.ruler = false -- Disable the default ruler
opt.scrolloff = 4 -- Lines of context
-- opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }
-- opt.shiftround = true -- Round indent
opt.shiftwidth = 4 -- Size of an indent
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.showmode = false -- Dont show mode since we have a statusline
opt.showtabline = 0 -- Dont show tabline
opt.sidescrolloff = 8 -- Columns of context
opt.signcolumn = "yes" -- Always show the signcolumn, otherwise it would shift the text each time
opt.smartcase = true -- Don't ignore case with capitals
-- opt.smartindent = true -- Insert indents automatically
-- opt.smoothscroll = true
opt.softtabstop = 4 -- number of spaces in tab when editing
-- opt.spelllang = { "en" }
opt.splitbelow = true -- Put new windows below current
-- opt.splitkeep = "screen"
opt.splitright = true -- Put new windows right of current
-- opt.statuscolumn = [[%!v:lua.LazyVim.statuscolumn()]]
opt.tabstop = 4 -- Number of spaces tabs count for
opt.termguicolors = true -- True color support
-- opt.timeoutlen = vim.g.vscode and 1000 or 300 -- Lower than default (1000) to quickly trigger which-key
opt.title = true
opt.titlestring = "%{v:lua.title()}"
opt.undodir = vim.fn.stdpath('state') .. '/undo'
opt.undofile = true
-- opt.undolevels = 10000
-- opt.updatetime = 200 -- Save swap file and trigger CursorHold
opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
opt.wildmode = "longest:full,full" -- Command-line completion mode
-- opt.winminwidth = 5 -- Minimum window width
opt.wrap = false -- Disable line wrap

-- Fix markdown indentation settings
vim.g.markdown_recommended_style = 0

