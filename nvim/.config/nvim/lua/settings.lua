-- -- Enable true colors
-- vim.o.termguicolors = true
-- 
-- -- Line numbers
-- vim.wo.number = true
-- vim.wo.relativenumber = true
-- vim.wo.cursorline = true
-- 
-- -- Mouse support
-- vim.o.mouse = "a"
-- 
-- -- Buffer behavior
-- vim.o.hidden = true       -- allow switching buffers without saving
-- vim.o.wrap = false         -- wrap long lines
-- 
-- -- Tabs and indentation
-- vim.o.tabstop = 4
-- vim.o.shiftwidth = 4
-- vim.o.expandtab = true
-- vim.o.autoindent = true
-- 
-- -- Search options
-- vim.o.ignorecase = true
-- vim.o.smartcase = true
-- 
-- 
-- -- format on save
-- vim.api.nvim_create_autocmd("BufWritePre", {
--     callback = function()
--         vim.lsp.buf.format({
--             async = false,
--         })
--     end,
-- })
-- 
-- -- making erros visible
-- vim.diagnostic.config({
--     virtual_text = {
--         prefix = "●", -- symbol before error
--     },
--     signs = true,
--     underline = true,
--     update_in_insert = false,
--     severity_sort = true,
-- })
-- 
-- local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
-- 
-- for type, icon in pairs(signs) do
--     local hl = "DiagnosticSign" .. type
--     vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
-- end
-- 
-- vim.opt.signcolumn = "yes"
-- vim.cmd("highlight DiagnosticUnderlineError gui=underline")
-- vim.cmd("highlight DiagnosticUnderlineWarn gui=underline")
-- 
-- vim.schedule(function()
--     vim.diagnostic.config({
--         virtual_text = true,
--         signs = true,
--         underline = true,
--     })
-- end)
-- 
-- 
-- -- Open a terminal in a horizontal split at the bottom
-- vim.keymap.set('n', '<C-t>', ':sp | terminal<CR>i', { desc = "Terminal" })
-- vim.opt.splitbelow = true
-- vim.opt.splitright = true
-- 
-- 
-- -- Make it easier to get out of terminal mode (press Esc)
-- vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { desc = "Exit terminal mode" })
-- 
-- -- fix the esc delay 
-- vim.opt.ttimeoutlen = 0




-- Enable true colors
vim.o.termguicolors = true

-- Line numbers
vim.wo.number = true
vim.wo.relativenumber = true
vim.wo.cursorline = true

-- Mouse support
vim.o.mouse = "a"

-- Buffer behavior
vim.o.hidden = true       -- allow switching buffers without saving
vim.o.wrap = false        -- wrap long lines

-- Tabs and indentation
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.autoindent = true

-- Search options
vim.o.ignorecase = true
vim.o.smartcase = true

-- Format on save
vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function()
        vim.lsp.buf.format({ async = false })
    end,
})

-- Diagnostic configuration & signs (Modern Neovim 0.10+ API)
vim.diagnostic.config({
    virtual_text = {
        prefix = "●",
    },
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN]  = " ",
            [vim.diagnostic.severity.HINT]  = "󰠠 ",
            [vim.diagnostic.severity.INFO]  = " ",
        },
    },
})

vim.opt.signcolumn = "yes"
vim.cmd("highlight DiagnosticUnderlineError gui=underline")
vim.cmd("highlight DiagnosticUnderlineWarn gui=underline")

-- Open a terminal in a horizontal split at the bottom
vim.keymap.set('n', '<C-t>', ':sp | terminal<CR>i', { desc = "Terminal" })
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Exit terminal mode
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- Fix escape key delay (10ms prevents terminal sequence bugs)
vim.opt.ttimeoutlen = 10
