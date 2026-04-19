vim.g.mapleader = " "

local keymap = vim.keymap.set

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

vim.keymap.set("n", "<A-t>", vim.cmd.terminal)

keymap("n", "<Leader>pf", ":FzfLua files<CR>")
keymap("n", "<Leader>pb", ":FzfLua buffers<CR>")

-- harpoon shit
keymap("n", "<Leader>pe", ":lua require('harpoon.ui').toggle_quick_menu()<CR>")
keymap("n", "<Leader>pa", ":lua require('harpoon.mark').add_file()<CR>")
keymap("n", "<C-n>", ":lua require('harpoon.ui').nav_next()<CR>")
keymap("n", "<C-p>", ":lua require('harpoon.ui').nav_prev()<CR>")
