---- 1. Setup the completion capabilities for nvim-cmp
--local capabilities = require("cmp_nvim_lsp").default_capabilities()
--
---- 2. Define a global on_attach for all servers
--vim.api.nvim_create_autocmd("LspAttach", {
--    callback = function(args)
--        local bufnr = args.buf
--        local opts = { buffer = bufnr }
--        vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')
--
--        
--        -- Keymaps
--        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
--        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
--        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
--        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
--        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
--        vim.keymap.set("n", "<leader>gd", vim.lsp.buf.declaration, opts)
--    end,
--})
--
---- 3. Configure and Enable servers using the new API
---- This automatically merges with defaults provided by nvim-lspconfig
--vim.lsp.config("phpactor", {
--    capabilities = capabilities,
--})
--
----vim.lsp.config("jdtls", {
----    capabilities = capabilities,
----})
--
---- 4. Enable them
--vim.lsp.enable({"phpactor"})




-- 1. Global keymaps on LSP attach
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local bufnr = args.buf
        local opts = { buffer = bufnr }

        -- Keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>gd", vim.lsp.buf.declaration, opts)
    end,
})

-- 2. Safe completion capabilities fallback
local has_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
local capabilities = has_cmp 
    and cmp_nvim_lsp.default_capabilities() 
    or vim.lsp.protocol.make_client_capabilities()

-- 3. Configure servers via lspconfig (Works on Nvim 0.9, 0.10, and 0.11)
--local has_lspconfig, lspconfig = pcall(require, "lspconfig")
--if has_lspconfig then
--    lspconfig.phpactor.setup({
--        capabilities = capabilities,
--    })
--end

-- PHP LSP
vim.lsp.config("phpactor", {
    capabilities = capabilities,
})

vim.lsp.enable("phpactor")

-- Python LSP (basedpyright)
vim.lsp.config("basedpyright", {
    capabilities = capabilities,
    settings = {
        basedpyright = {
            analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly", -- keeps RAM usage extremely low
            },
        },
    },
})
vim.lsp.enable("basedpyright")

-- Python Linter / Formatter (Ruff)
vim.lsp.config("ruff", {
    capabilities = capabilities,
})
vim.lsp.enable("ruff")
