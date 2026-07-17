-- 1. Setup the completion capabilities for nvim-cmp
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- 2. Define a global on_attach for all servers
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local bufnr = args.buf
        local opts = { buffer = bufnr }
        vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

        
        -- Keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>gd", vim.lsp.buf.declaration, opts)
    end,
})

-- 3. Configure and Enable servers using the new API
-- This automatically merges with defaults provided by nvim-lspconfig
vim.lsp.config("phpactor", {
    capabilities = capabilities,
})

--vim.lsp.config("jdtls", {
--    capabilities = capabilities,
--})

-- 4. Enable them
vim.lsp.enable({"phpactor"})

