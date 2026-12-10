-- Sets line numbers relative to the cursor. The cursor is still absolute line.
vim.cmd("set number relativenumber")

vim.opt.termguicolors = true

-- Highlights the line where the cursor is
vim.cmd("set cursorline")

-- Blinking Cursor
vim.cmd("set guicursor=a:blinkon5-blinkwait5-blinkoff5")

-- Set tabs to 4 spaces
vim.cmd("set tabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set softtabstop=4")
vim.cmd("set expandtab")

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "make",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = false
  end,
})

-- Scroll offset, how many lines of buffer space until a scroll happens.
vim.cmd("set scrolloff=10")

-- Sets color column at 80 columns.
vim.cmd("set cc=80")

-- Yanking and pasting from system clipboard
vim.cmd("set clipboard=unnamedplus")
