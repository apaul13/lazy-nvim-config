-- ~/.config/nvim/lua/plugins/ide.lua

return {
    -- File explorer (project structure view)
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        keys = {
            { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle file explorer" },
            { "<leader>o", "<cmd>Neotree focus<cr>",  desc = "Focus file explorer" },
        },
        opts = {
            window = { width = 30 },
            filesystem = {
                follow_current_file = { enabled = true },
                hijack_netrw_behavior = "open_current",
            },
        },
    },

    -- Fuzzy finder (file search, grep, etc.)
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<cr>",            desc = "Find files" },
            { "<leader>fg", "<cmd>Telescope live_grep<cr>",             desc = "Live grep" },
            { "<leader>fb", "<cmd>Telescope buffers<cr>",               desc = "Find buffers" },
            { "<leader>fr", "<cmd>Telescope oldfiles<cr>",              desc = "Recent files" },
            { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>",  desc = "Document symbols" },
            { "<leader>fS", "<cmd>Telescope lsp_workspace_symbols<cr>", desc = "Workspace symbols" },
        },
        config = function()
            require("telescope").setup({
              defaults = {
                -- Use vim regex highlighting in previewer instead of treesitter
                previewer = true,
                preview = {
                  treesitter = false,
                },
              },
              extensions = { fzf = {} },
            })
            require("telescope").load_extension("fzf")
        end,
    },

    -- Mason (installs language servers)
    {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        opts = {},
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        opts = {
            ensure_installed = { "lua_ls", "ts_ls", "pyright", "rust_analyzer" },
            automatic_installation = true,
        },
    },

    -- Native LSP setup
    {
        -- Provides the LSP config definitions (capabilities, default cmd, etc.)
        -- without the old require('lspconfig') framework on top
        "neovim/nvim-lspconfig",
        dependencies = { "williamboman/mason-lspconfig.nvim" },
        config = function()
            -- nvim-lspconfig now ships config *definitions* that vim.lsp.config reads.
            -- We just enable each server with vim.lsp.enable() and optionally
            -- override settings via vim.lsp.config().

            -- Per-server overrides (optional)
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                        workspace = { checkThirdParty = false },
                    },
                },
            })

            -- Enable servers (reads definitions bundled with nvim-lspconfig)
            vim.lsp.enable({ "lua_ls", "ts_ls", "pyright", "rust_analyzer" })

            -- Keymaps on attach
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local map = function(keys, func, desc)
                        vim.keymap.set("n", keys, func, { buffer = args.buf, desc = desc })
                    end
                    map("gd", vim.lsp.buf.definition, "Go to definition")
                    map("gr", vim.lsp.buf.references, "Go to references")
                    map("gI", vim.lsp.buf.implementation, "Go to implementation")
                    map("K", vim.lsp.buf.hover, "Hover docs")
                    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
                    map("<leader>d", vim.diagnostic.open_float, "Show diagnostics")
                    map("[d", vim.diagnostic.goto_prev, "Prev diagnostic")
                    map("]d", vim.diagnostic.goto_next, "Next diagnostic")
                end,
            })
        end,
    },
    -- Autocompletion
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "rafamadriz/friendly-snippets",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            require("luasnip.loaders.from_vscode").lazy_load()

            cmp.setup({
                snippet = {
                    expand = function(args) luasnip.lsp_expand(args.body) end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<CR>"]      = cmp.mapping.confirm({ select = true }),
                    ["<Tab>"]     = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                }),
            })
        end,
    },

    -- Treesitter (syntax highlighting + code awareness)
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").setup({
                ensure_installed = { "lua", "typescript", "python", "rust", "json", "yaml", "markdown" },
            })
        end,
    },

    -- Status line
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = { theme = "auto", globalstatus = true },
            sections = {
                lualine_c = { { "filename", path = 1 } }, -- show relative path
            },
        },
    },

    -- Buffer tabs
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = "nvim-tree/nvim-web-devicons",
        opts = {
            options = {
                diagnostics = "nvim_lsp",
                offsets = {
                    { filetype = "neo-tree", text = "Explorer", highlight = "Directory" },
                },
            },
        },
    },

    -- Git signs in the gutter
    {
        "lewis6991/gitsigns.nvim",
        opts = {
            signs = {
                add          = { text = "▎" },
                change       = { text = "▎" },
                delete       = { text = "" },
                topdelete    = { text = "" },
                changedelete = { text = "▎" },
            },
            on_attach = function(buf)
                local gs = package.loaded.gitsigns
                local map = function(keys, func, desc)
                    vim.keymap.set("n", keys, func, { buffer = buf, desc = desc })
                end
                map("]h", gs.next_hunk, "Next hunk")
                map("[h", gs.prev_hunk, "Prev hunk")
                map("<leader>gh", gs.preview_hunk, "Preview hunk")
                map("<leader>gb", gs.blame_line, "Blame line")
            end,
        },
    },

    -- Indent guides
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        opts = {},
    },

    -- Auto pairs
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    },

    -- Better commenting for JSX/TSX

    --     require("ts_context_commentstring").setup({
    --       enable_autocmd = false,
    --     })
    --   end,
    -- },

    {
      "numToStr/Comment.nvim",
      lazy = false,
      dependencies = {
        "JoosepAlviste/nvim-ts-context-commentstring",
      },
      config = function()
        require("ts_context_commentstring").setup({
          enable_autocmd = false,
        })
        require("Comment").setup({
          pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
        })
      end,
    },
    -- Which-key (keybinding hints)
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {},
    },

    -- Colorscheme
    {
      'sainnhe/sonokai',
      lazy = false,
      priority = 1000,
      config = function()
        -- Optionally configure and load the colorscheme
        -- directly inside the plugin declaration.
        vim.g.sonokai_style = "shusia"
        vim.g.sonokai_enable_italic = true
        vim.cmd.colorscheme('sonokai')
      end
    },
    -- {
    --     "catppuccin/nvim",
    --     name = "catppuccin",
    --     priority = 1000,
    --     config = function()
    --         vim.cmd.colorscheme("catppuccin-mocha")
    --     end,
    -- },
}
