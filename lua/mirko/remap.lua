vim.g.mapleader = " "

local keymap = vim.keymap.set

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

vim.keymap.set("n", "<A-t>", vim.cmd.terminal)

keymap("n", "<Leader>pf", ":FzfLua files<CR>")
keymap("n", "<Leader>pb", ":FzfLua buffers<CR>")
