-- KEYBINDS
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv") -- Alt Up/Down in vscode
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "<C-d>", "<C-d>zz") -- Keep cursor in place while moving up/down page
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")       -- center screen when looping search results
vim.keymap.set("n", "N", "Nzzzv")

-- paste and don't replace clipboard over deleted text
vim.keymap.set("x", "<C-v>", [["_dP]])
-- 1. Remapea la tecla d para que borre sin copiar (usar registro "_)
vim.keymap.set({ "n", "v" }, "d", [["_d]])

-- 2. Remapea <leader>d para que borre y copie normalmente (registro por defecto)
vim.keymap.set({ "n", "v" }, "<leader>d", "d")

-- sometimes in insert mode, control-c doesn't exactly work like escape
-- vim.keymap.set("i", "<C-c>", "<Esc>")

vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")

vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

-- Replace words in line and in whole code
vim.keymap.set("n", "<leader>s", [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])

vim.keymap.set("n", "<leader>S", [[:%s/\<<C-r><C-w>\>//gIc<Left><Left><Left><Left>]])

-- yank into clipboard even if on ssh
vim.keymap.set('n', '<leader>y', '<Plug>OSCYankOperator')
vim.keymap.set('v', '<leader>y', '<Plug>OSCYankVisual')

-- reload without exiting vim
vim.keymap.set("n", "<leader>rl", "<cmd>source $LOCALAPPDATA/nvim/init.lua<cr>")

-- source file
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end)

-- Ctrl+E: Ir al final de la línea en modo normal
vim.keymap.set("n", "<C-d>", "$", { noremap = true, silent = true })

-- Ctrl+E: Ir al final de la línea y entrar a modo insert en modo insert
vim.keymap.set("i", "<C-d>", "<Esc>A", { noremap = true, silent = true })

-- Ctrl+A: Ir al inicio de la línea en modo normal
vim.keymap.set("n", "<C-a>", "^", { noremap = true, silent = true })

-- Ctrl+A: Ir al inicio de la línea y entrar a modo insert en modo insert
vim.keymap.set("i", "<C-a>", "<Esc>I", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>I", "gg=G", { desc = "Autoindent whole file" })

vim.api.nvim_set_keymap('v', '<C-c>', '"+y', { noremap = true, silent = true })

-- Magma keybinds for jupyter notebooks
vim.keymap.set('n', '<leader>mi', ':MagmaInit python<CR>', { noremap = true })
vim.keymap.set('n', '<leader>ml', ':MagmaEvaluateLine<CR>', { noremap = true })
vim.keymap.set('v', '<leader>mv', ':<C-u>MagmaEvaluateVisual<CR>', { noremap = true })
vim.keymap.set('n', '<leader>mc', ':MagmaInterrupt<CR>', { noremap = true })
