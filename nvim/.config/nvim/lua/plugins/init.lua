return {


    -- catppuccin colorscheme
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = false,       -- load immediately
        priority = 1000,    -- load before other plugins
        config = function()
            --  Enable transparency in the configuration setup
            require("catppuccin").setup({
                transparent_background = true,
                integrations = {
                    cmp = true,
                    gitsigns = true,
                    nvimtree = true,
                    treesitter = true,
                    notify = true,
                    mini = {
                        enabled = true,
                        indentscope = true,
                    },
                },
            })
            -- load the color scheme 
            vim.cmd([[colorscheme catppuccin]])

        end,
    },

    --onedark theme 
    -- {
    --    "navarasu/onedark.nvim",
    --    priority = 1000, -- make sure to load this before all the other start plugins
    --    config = function()
    --        require('onedark').setup {
    --            style = 'darker'
    --        }
    --        require('onedark').load()
    --    end
    -- },
    
    -- Status line
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" }, -- optional, for file icons
        config = function()
            require("lualine").setup({
                options = {
                    theme = "auto",        -- matches your colorscheme
                    icons_enabled = true,        -- show icons
                    section_separators = {left = "", right= ""},
                    component_separators = {left = "", right= ""},
                    globalstatus = true,         -- single status line for all windows
                },
                sections = {
                    lualine_a = {'mode'},
                    lualine_b = {'branch', 'diff', 'diagnostics'},
                    lualine_c = {'filename'},
                    lualine_x = {'encoding', 'fileformat', 'filetype'},
                    lualine_y = {'progress'},
                    lualine_z = {'location'}
                },
            })
        end,
    },
    -- Telescope fuzzy finder
    {
        "nvim-telescope/telescope.nvim",
        -- branch = "0.1.x",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local telescope = require("telescope")
            telescope.setup{
                defaults = {
                    file_ignore_patterns = {"node_modules", ".git/","target/"},
                    layout_strategy = "horizontal",
                    prompt_prefix = "🔍 ",
                },
            }

            local builtin = require("telescope.builtin")
            -- Keymaps
            vim.keymap.set('n', '<C-f>', builtin.find_files, {desc="Find Files"})
            vim.keymap.set('n', '<C-g>', builtin.live_grep, {desc="Grep Text in Project"})
            vim.keymap.set('n', '<C-e>', builtin.buffers, {desc="Find in Buffers"})
        end,
    },
    -- Treesitter

    -- {
    --     {
    --         "nvim-treesitter/nvim-treesitter",
    --         dependencies = {
    --             "nvim-treesitter/nvim-treesitter-textobjects",
    --         },
    --         branch = "main",
    --         config = function()
    --             require("nvim-treesitter.config").setup({
    --                 -- A list of parser names, or "all"
    --                 ensure_installed = {
    --                     "vimdoc",
    --                     "javascript",
    --                     "typescript",
    --                     "c",
    --                     "java",
    --                     "css",
    --                     "php",
    --                     "python",
    --                     "lua",
    --                     "rust",
    --                     "jsdoc",
    --                     "bash",
    --                     "go",
    --                     "markdown",
    --                     "markdown_inline",
    --                 },
    --
    --                 -- Install parsers synchronously (only applied to `ensure_installed`)
    --                 sync_install = false,
    --
    --                 -- Automatically install missing parsers when entering buffer
    --                 -- Recommendation: set to false if you don"t have `tree-sitter` CLI installed locally
    --                 auto_install = false,
    --
    --                 indent = {
    --                     enable = true,
    --                 },
    --
    --                 highlight = {
    --                     -- `false` will disable the whole extension
    --                     enable = true,
    --                     disable = function(lang, buf)
    --                         if lang == "html" then
    --                             print("disabled")
    --                             return true
    --                         end
    --
    --                         local max_filesize = 100 * 1024 -- 100 KB
    --                         local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
    --                         if ok and stats and stats.size > max_filesize then
    --                             vim.notify(
    --                                 "File larger than 100KB treesitter disabled for performance",
    --                                 vim.log.levels.WARN,
    --                                 { title = "Treesitter" }
    --                             )
    --                             return true
    --                         end
    --                     end,
    --
    --                     -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    --                     -- Set this to `true` if you depend on "syntax" being enabled (like for indentation).
    --                     -- Using this option may slow down your editor, and you may see some duplicate highlights.
    --                     -- Instead of true it can also be a list of languages
    --                     additional_vim_regex_highlighting = { "markdown" },
    --                     -- additional_vim_regex_highlighting = false,
    --                 },
    --             })
    --
    --             local treesitter_parser_config = require("nvim-treesitter.parsers").get_parser_configs()
    --             treesitter_parser_config.templ = {
    --                 install_info = {
    --                     url = "https://github.com/vrischmann/tree-sitter-templ.git",
    --                     files = { "src/parser.c", "src/scanner.c" },
    --                     branch = "master",
    --                 },
    --             }
    --
    --             vim.treesitter.language.register("templ", "templ")
    --         end,
    --     },
    --
    --     {
    --         "nvim-treesitter/nvim-treesitter-context",
    --         after = "nvim-treesitter",
    --         config = function()
    --             require("treesitter-context").setup({
    --                 enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
    --                 multiwindow = false, -- Enable multiwindow support.
    --                 max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
    --                 min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
    --                 line_numbers = true,
    --                 multiline_threshold = 20, -- Maximum number of lines to show for a single context
    --                 trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
    --                 mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
    --                 -- Separator between context and content. Should be a single character string, like '-'.
    --                 -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
    --                 separator = nil,
    --                 zindex = 20, -- The Z-index of the context window
    --                 on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
    --             })
    --         end,
    --     },
    -- },


    -- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        dependencies = {
            { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
        },
        config = function()
            require("nvim-treesitter").setup({
                ensure_installed = {
                    "vimdoc",
                    "javascript",
                    "typescript",
                    "c",
                    "java",
                    "css",
                    "php",
                    "python",
                    "lua",
                    "rust",
                    "jsdoc",
                    "bash",
                    "go",
                    "markdown",
                    "markdown_inline",
                },
            })
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-context",
        config = function()
            require("treesitter-context").setup({
                enable = true,
                max_lines = 0,
                min_window_height = 0,
                line_numbers = true,
                multiline_threshold = 20,
                trim_scope = "outer",
                mode = "cursor",
                zindex = 20,
            })
        end,
    },



    -- mason&lsp config  
    {
        "neovim/nvim-lspconfig",
    },

    {

        "williamboman/mason.nvim",
        build = ":MasonUpdate",  -- updates registry
        config = function()
            require("mason").setup()
        end,
    },

    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "phpactor", "jdtls", "basedpyright", "ruff" },
                automatic_installation = true,
                -- Tell mason-lspconfig NOT to automatically enable jdtls!
                automatic_enable = {
                    exclude = { "jdtls" },
                },
            })
        end,
    },
    --  nvim-jdtls plugin entry
    {
        "mfussenegger/nvim-jdtls",
        ft = { "java" }, -- Only load when opening a Java file
    },




    -- Autocompletion and snippets
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",     -- LSP completion source
            "hrsh7th/cmp-buffer",       -- buffer completion
            "hrsh7th/cmp-path",         -- filesystem paths
            "hrsh7th/cmp-cmdline",      -- cmdline completion
            "L3MON4D3/LuaSnip",         -- snippet engine
            "saadparwaiz1/cmp_luasnip", -- snippet completions
            "rafamadriz/friendly-snippets" -- ready-to-use snippets
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            -- Load friendly snippets
            require("luasnip.loaders.from_vscode").lazy_load()

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-d>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                }, {
                        { name = "buffer" },
                    }),
            })

            -- Command-line completion for `/` (search)
            cmp.setup.cmdline("/", {
                mapping = cmp.mapping.preset.cmdline(),
                sources = {
                    { name = "buffer" }
                }
            })

            -- Command-line completion for `:` (commands)
            cmp.setup.cmdline(":", {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({
                    { name = "path" }
                }, {
                        { name = "cmdline" }
                    })
            })
        end,
    },

    --Linting and error detection 

    {
        "nvimtools/none-ls.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local null_ls = require("null-ls")

            null_ls.setup({
                sources = {
                    null_ls.builtins.diagnostics.phpcs,
                    null_ls.builtins.formatting.phpcsfixer,
                },
            })
        end,
    },

    -- Autoclose brackets and quotes
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = function()
            local autopairs = require("nvim-autopairs")

            autopairs.setup({
                check_ts = true, -- use treesitter to check for pairs
                ts_config = {
                    lua = { "string" }, -- don't add pairs in lua string nodes
                    javascript = { "template_string" },
                },
            })

            -- If you want it to work with nvim-cmp (confirming completion adds a pair)
            local cmp_autopairs = require("nvim-autopairs.completion.cmp")
            local cmp = require("cmp")
            cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
        end,
    },

    -- Auto-close and auto-rename HTML tags
    {
        "windwp/nvim-ts-autotag",
        config = function()
            require('nvim-ts-autotag').setup({
                opts = {
                    enable_close = true,           -- Auto close tags
                    enable_rename = true,          -- Auto rename pairs of tags
                    enable_close_on_slash = false, -- Auto close on trailing </
                },
                -- This works with your existing treesitter parsers
                per_filetype = {
                    ["html"] = { enable_close = true },
                    ["php"] = { enable_close = true },
                    ["javascript"] = { enable_close = true },
                }
            })
        end,
    },

    --nvim tree
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false,
        dependencies = {
            "nvim-tree/nvim-web-devicons", -- optional, for file icons
        },
        config = function()
            require("nvim-tree").setup({
                sort_by = "case_sensitive",
                view = {
                    width = 30,
                },
                renderer = {
                    group_empty = true,
                },
                filters = {
                    dotfiles = true,
                    custom = {
                    "^\\.git$",
                    "^\\.settings$",
                    "^\\.classpath$",
                    "^\\.project$",
                    "^target$",
                    "^build$",
                    "^\\.gradle$",
                    },

                },
                -- Disable live LSP diagnostic updates inside the file tree (Main fix for JDTLS lag)
                diagnostics = {
                    enable = false,
                },
                -- Prevent scanning inside git-ignored folders like target/ or build/
                git = {
                    enable = true,
                    ignore = true,
                    timeout = 200,
                },
                -- Debounce file watching events
                filesystem_watchers = {
                    enable = true,
                    debounce_delay = 100,
                    ignore_dirs = {
                        "target",
                        "build",
                        ".gradle",
                        ".git",
                    },
                },
                -- Avoid heavy recalculations when switching active files
                update_focused_file = {
                    enable = true,
                    update_root = false,
                },


            })

            -- Set the keymap to toggle the tree
            -- (This uses <leader>e, which is usually \e or <Space>e)
            vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })
        end,
    },

    -- Database Support (MySQL)
    {
        'kristijanhusak/vim-dadbod-ui',
        dependencies = {
            { 'tpope/vim-dadbod', lazy = true },
            { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = true },
        },
        cmd = {
            'DBUI',
            'DBUIToggle',
            'DBUIAddConnection',
            'DBUIFindBuffer',
        },
        init = function()
            -- Use Nerd Fonts for cleaner icons in the sidebar
            vim.g.db_ui_use_nerd_fonts = 1
        end,
    },

    -- loading local env variables for a project
    { 'tpope/vim-dotenv' },


    -- gitSigns  

    {
        "lewis6991/gitsigns.nvim",
        event = "BufReadPre", -- Load before reading a buffer
        opts = {
            signs = {
                add          = { text = '│' },
                change       = { text = '│' },
                delete       = { text = '_' },
                topdelete    = { text = '‾' },
                changedelete = { text = '~' },
                untracked    = { text = '┆' },
            },
            -- You can add more configuration options here
        },

    },

    -- indent guides
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        ---@module "ibl"
        ---@type ibl.config
        opts = {
            scope = {
                -- 1. Use the custom highlight group defined below
                highlight = { "IblLightBlue" },
                -- 2. Turn off the horizontal underline start/end flags
                show_start = false,
                show_end = false,
            },
            whitespace = {
                remove_blankline_trail = false,
            },
            indent = {
                -- If shifting doesn't work, try switching to a different pipe variant:
                char = "│", -- Standard vertical line │
                -- Alternatives if it still looks bad: "┃", "┋", "┆"
            },   
        },
        config = function(_, opts)
            -- 3. Define the actual light blue color when the plugin loads
            local hooks = require("ibl.hooks")
            hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
                vim.api.nvim_set_hl(0, "IblLightBlue", { fg = "#56b6c2" }) -- Light blue hex code
            end)

            -- 4. Pass the modified options table into setup
            require("ibl").setup(opts)
        end,
    },
    --vim be good game 
    { "ThePrimeagen/vim-be-good" },

    -- Upgrades default vim.ui interfaces (code actions, inputs) to Telescope
    -- {
    --     "stevearc/dressing.nvim",
    --     opts = {
    --         select = {
    --             backend = { "telescope", "fzf_lua", "builtin" },
    --             telescope = require("telescope.themes").get_dropdown({}),
    --         },
    --     },
    -- }
    {
        "stevearc/dressing.nvim",
        opts = {
            select = {
                backend = { "telescope", "fzf_lua", "builtin" },
                telescope = require("telescope.themes").get_dropdown({}),
            },
        },
    }
  
}

  
