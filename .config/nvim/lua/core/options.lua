local opt = vim.opt

opt.termguicolors = true

opt.number = true
opt.relativenumber = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

opt.wrap = true

opt.ignorecase = true
opt.smartcase = true

opt.cursorline = true
opt.signcolumn = "yes"
opt.laststatus = 3
opt.tabline = "%!v:lua.require'core.tabline'.render()"
opt.winborder = "rounded"

opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.fillchars:append("diff:╱")

opt.splitright = true
opt.splitbelow = true

opt.clipboard = "unnamedplus"

opt.scrolloff = 10

opt.undofile = true

opt.inccommand = "split"

opt.confirm = true

opt.swapfile = false

-- Russian layout keys act as their English counterparts outside Insert mode
opt.langmap = require("core.layout").langmap()

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})
