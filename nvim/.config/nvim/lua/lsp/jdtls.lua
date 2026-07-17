-- local M = {}
-- 
-- function M.setup()
--     local status_ok, jdtls = pcall(require, "jdtls")
--     if not status_ok then
--         return
--     end
-- 
--     -- 1. Find Mason's JDTLS installation paths dynamically
--     local mason_path = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
--     local launcher_jar = vim.fn.glob(mason_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")
-- 
--     -- Determine platform config (config_linux, config_mac, or config_win)
--     local os_config = "config_linux"
--     if vim.fn.has("mac") == 1 then
--         os_config = "config_mac"
--     elseif vim.fn.has("win32") == 1 then
--         os_config = "config_win"
--     end
-- 
--     -- 2. Define unique project workspace directory
--     local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
--     local workspace_dir = vim.fn.stdpath("data") .. "/site/java-workspace/" .. project_name
-- 
--     -- 3. Build the JDTLS launch command and settings
--     local config = {
--         cmd = {
--             "java", -- Ensure Java 17+ is installed on $PATH
--             "-Declipse.application=org.eclipse.jdt.ls.core.id1",
--             "-DOSGI_BUNDLES_GROUP_ALIAS=StandardServer",
--             "-Dosgi.bundles.defaultStartLevel=4",
--             "-Declipse.product=org.eclipse.jdt.ls.core.product",
--             "-Dlog.level=ALL",
--             "-Xmx1g",
--             "--add-modules=ALL-SYSTEM",
--             "--add-opens", "java.base/java.util=ALL-UNNAMED",
--             "--add-opens", "java.base/java.lang=ALL-UNNAMED",
-- 
--             "-jar", launcher_jar,
--             "-configuration", mason_path .. "/" .. os_config,
--             "-data", workspace_dir,
--         },
--         root_dir = jdtls.setup.find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" }),
--         capabilities = require("cmp_nvim_lsp").default_capabilities(),
--         settings = {
--             java = {
--                 signatureHelp = { enabled = true },
--                 contentProvider = { preferred = "fernflower" },
--                 completion = {
--                     favoriteStaticMembers = {
--                         "org.hamcrest.MatcherAssert.assertThat",
--                         "org.hamcrest.Matchers.*",
--                         "org.hamcrest.CoreMatchers.*",
--                         "org.junit.jupiter.api.Assertions.*",
--                         "java.util.Objects.requireNonNull",
--                         "java.util.Objects.requireNonNullElse",
--                         "org.mockito.Mockito.*",
--                     },
--                 },
--                 sources = {
--                     organizeImports = {
--                         starThreshold = 9999,
--                         staticStarThreshold = 9999,
--                     },
--                 },
--             },
--         },
--         on_attach = function(client, bufnr)
--             local opts = { buffer = bufnr }
-- 
--             -- Custom Java keymaps
--             vim.keymap.set("n", "<leader>oi", jdtls.organize_imports, { buffer = bufnr, desc = "Organize Imports" })
--             vim.keymap.set("n", "<leader>xv", jdtls.extract_variable, { buffer = bufnr, desc = "Extract Variable" })
--             vim.keymap.set("n", "<leader>xc", jdtls.extract_constant, { buffer = bufnr, desc = "Extract Constant" })
--             vim.keymap.set("v", "<leader>xm", function() jdtls.extract_method(true) end, { buffer = bufnr, desc = "Extract Method" })
--         end,
--     }
-- 
--     -- 4. Start or attach the JDTLS instance
--     jdtls.start_or_attach(config)
-- end
-- 
-- return M





local M = {}

function M.setup()
    local status_ok, jdtls = pcall(require, "jdtls")
    if not status_ok then
        return
    end

    -- 1. Find Mason's JDTLS installation paths
    local mason_path = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
    local launcher_jar = vim.fn.glob(mason_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")

    -- Guard against execution before Mason installs jdtls
    if launcher_jar == "" then
        return
    end

    -- Determine platform config
    local os_config = "config_linux"
    if vim.fn.has("mac") == 1 then
        os_config = "config_mac"
    elseif vim.fn.has("win32") == 1 then
        os_config = "config_win"
    end

    -- 2. Define unique project workspace directory
    local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
    local workspace_dir = vim.fn.stdpath("data") .. "/site/java-workspace/" .. project_name

    -- Safe capabilities fallback
    local has_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
    local capabilities = has_cmp 
        and cmp_nvim_lsp.default_capabilities() 
        or vim.lsp.protocol.make_client_capabilities()

    -- 3. Build the JDTLS launch command and settings
    local config = {
        cmd = {
            "java",
            "-Declipse.application=org.eclipse.jdt.ls.core.id1",
            "-DOSGI_BUNDLES_GROUP_ALIAS=StandardServer",
            "-Dosgi.bundles.defaultStartLevel=4",
            "-Declipse.product=org.eclipse.jdt.ls.core.product",
            "-Dlog.level=ALL",
            "-Xmx1g",
            "--add-modules=ALL-SYSTEM",
            "--add-opens", "java.base/java.util=ALL-UNNAMED",
            "--add-opens", "java.base/java.lang=ALL-UNNAMED",

            "-jar", launcher_jar,
            "-configuration", mason_path .. "/" .. os_config,
            "-data", workspace_dir,
        },
        root_dir = jdtls.setup.find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" }),
        capabilities = capabilities,
        settings = {
            java = {
                signatureHelp = { enabled = true },
                contentProvider = { preferred = "fernflower" },
                completion = {
                    favoriteStaticMembers = {
                        "org.hamcrest.MatcherAssert.assertThat",
                        "org.hamcrest.Matchers.*",
                        "org.hamcrest.CoreMatchers.*",
                        "org.junit.jupiter.api.Assertions.*",
                        "java.util.Objects.requireNonNull",
                        "java.util.Objects.requireNonNullElse",
                        "org.mockito.Mockito.*",
                    },
                },
                sources = {
                    organizeImports = {
                        starThreshold = 9999,
                        staticStarThreshold = 9999,
                    },
                },
            },
        },
        on_attach = function(_, bufnr)
            local opts = { buffer = bufnr }
            vim.keymap.set("n", "<leader>oi", jdtls.organize_imports, { buffer = bufnr, desc = "Organize Imports" })
            vim.keymap.set("n", "<leader>xv", jdtls.extract_variable, { buffer = bufnr, desc = "Extract Variable" })
            vim.keymap.set("n", "<leader>xc", jdtls.extract_constant, { buffer = bufnr, desc = "Extract Constant" })
            vim.keymap.set("v", "<leader>xm", function() jdtls.extract_method(true) end, { buffer = bufnr, desc = "Extract Method" })
        end,
    }

    -- 4. Start or attach the JDTLS instance
    jdtls.start_or_attach(config)
end

return M
