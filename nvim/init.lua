vim.opt.runtimepath = fixed_rt

require('config.options')
require('config.keybinds')
require('config.lazy')

--vim.api.nvim_create_autocmd("BufWritePre", {
--  pattern = "*",
--callback = function()
--  vim.cmd("normal! gg=G")
--end,
--})
