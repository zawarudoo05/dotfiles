-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

vim.opt.rtp:prepend(lazypath)

-- basic settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"


-- Load settings
require("settings")
-- setup plugins
require("lazy").setup("plugins")
require("lsp")

-- Auto-enable database completion when you open an SQL file
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "sql", "mysql", "plsql" },
  callback = function()
    require('cmp').setup.buffer({
      sources = {
        { name = 'vim-dadbod-completion' },
        { name = 'luasnip' },
        { name = 'buffer' },
      },
    })
  end,
})

-- Dedicated FileType autocmd for Java / nvim-jdtls
vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    require("lsp.jdtls").setup()
  end,
})
