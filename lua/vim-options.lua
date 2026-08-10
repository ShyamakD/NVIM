vim.wo.number = true            -- to display the number lines on the left
vim.o.clipboard = "unnamedplus" --to sync the clipboard between os and neowim
vim.o.autoindent = true
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.g.mapleader = " "
vim.keymap.set({ "n", "i", "v" }, "<D-s>", "<Esc><cmd>w<CR>", { silent = true })
