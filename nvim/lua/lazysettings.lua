-- Lazy setup
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
    {
        'KingCol13/modelica-nvim'
    },

    -- Mini
    {
        'echasnovski/mini.nvim',
        version = false,
        config = function()
            -- text editing
            require("mini.ai").setup()
            -- require("mini.align").setup()
            require("mini.comment").setup()
            require("mini.completion").setup()
            require("mini.move").setup()
            require("mini.operators").setup()
            -- require("mini.pairs").setup()
            require("mini.snippets").setup()
            require("mini.splitjoin").setup()
            require("mini.surround").setup({
                mappings = {
                    add = 'sa', -- Add surrounding in Normal and Visual modes
                    delete = 'ds', -- Delete surrounding
                    find = 'sf', -- Find surrounding (to the right)
                    find_left = 'sF', -- Find surrounding (to the left)
                    highlight = 'sh', -- Highlight surrounding
                    replace = 'cs', -- Replace surrounding
                    update_n_lines = 'sn', -- Update `n_lines`
                    suffix_last = 'l', -- Suffix to search with "prev" method
                    suffix_next = 'n', -- Suffix to search with "next" method
                },
            })

            -- general workflow
            require("mini.basics").setup({
                options = { basic = true, extra_ui = true, win_borders = 'single', },
                mappings = { basic = true, option_toggle_prefix = [[]], windows = false, move_with_alt = false, },
                autocommands = { basic = true, relnum_in_visual_mode = true, },
                silent = false,
            })
            require("mini.bracketed").setup()
            require("mini.bufremove").setup()
            -- require("mini.clue").setup()
            -- require("mini.deps").setup()
            -- require("mini.diff").setup()
            -- require("mini.extra").setup()
            -- require("mini.files").setup()
            -- require("mini.git").setup()
            require("mini.jump").setup()
            -- require("mini.jump2d").setup()
            -- require("mini.misc").setup() -- something mitght be useful
            -- require("mini.pick").setup()
            -- require("mini.sessions").setup()
            -- require("mini.visits").setup()

            -- appearence
            require("mini.animate").setup({
                    -- Cursor path
                    cursor = {
                        enable = true,
                    },

                    -- Vertical scroll
                    scroll = {
                        enable = false,
                    },

                    -- Window resize
                    resize = {
                        enable = true,
                    },

                    -- Window open
                    open = {
                        enable = true,
                    },

                -- Window close
                close = {
                    enable = true,
                },
            })
            require("mini.cursorword").setup()
            require("mini.hipatterns").setup({
                highlighters = {
                    hex_color = require("mini.hipatterns").gen_highlighter.hex_color(),
                } })
            require("mini.icons").setup()
            require("mini.map").setup()
            -- require("mini.starter").setup({
            --     header = " ▌ ▌   ▜▜     ▛▀▘         ▀▀▌      \n ▙▄▌▞▀▖▐▐ ▞▀▖ ▙▄ ▙▀▖▙▀▖▞▀▖ ▞ ▝▀▖▞▀▖\n ▌ ▌▛▀ ▐▐ ▌ ▌ ▌  ▌  ▌  ▛▀ ▞  ▞▀▌▌ ▖\n ▘ ▘▝▀▘ ▘▘▝▀  ▀▀▘▘  ▘  ▝▀▘▀▀▘▝▀▘▝▀ ",
            -- })
            require("mini.statusline").setup()
            require("mini.tabline").setup()
            require("mini.trailspace").setup()
        end
    },

    -- Smart splits for kitty
    {
        'smart-splits-nvim/smart-splits.nvim',
        version = '^3.0.0',
        -- optional: install a backend
        dependencies = {
            {
                'smart-splits-nvim/backend-kitty',
                main = 'smart-splits-backend-kitty',
                opts = {
                    --[[ backend-specific options go here ]]
                },
            },
        },
        opts = {
            mux = { backend = 'smart-splits-backend-kitty' },
        },
        config=function()
            require('smart-splits').setup({
                mux = {
                    backend = { 'smart-splits-backend-kitty'},
                },
            })
            vim.keymap.set('n', '<A-h>', require('smart-splits').resize_left)
            vim.keymap.set('n', '<A-j>', require('smart-splits').resize_down)
            vim.keymap.set('n', '<A-k>', require('smart-splits').resize_up)
            vim.keymap.set('n', '<A-l>', require('smart-splits').resize_right)
            vim.keymap.set('n', '<C-h>', require('smart-splits').move_cursor_left)
            vim.keymap.set('n', '<C-j>', require('smart-splits').move_cursor_down)
            vim.keymap.set('n', '<C-k>', require('smart-splits').move_cursor_up)
            vim.keymap.set('n', '<C-l>', require('smart-splits').move_cursor_right)
            vim.keymap.set('n', '<leader><leader>h', require('smart-splits').swap_buf_left)
            vim.keymap.set('n', '<leader><leader>j', require('smart-splits').swap_buf_down)
            vim.keymap.set('n', '<leader><leader>k', require('smart-splits').swap_buf_up)
            vim.keymap.set('n', '<leader><leader>l', require('smart-splits').swap_buf_right)
        end
    },
    -- {
    --     'mrjones2014/smart-splits.nvim',
    --     build = './kitty/install-kittens.bash' ,
    --     config = function()
    --         require('smart-splits').setup({
    --             move_cursor_same_row = false,
    --             cursor_follows_swapped_bufs = false,
    --             resize_mode = {
    --                 quit_key = '<ESC>',
    --                 resize_keys = { 'h', 'j', 'k', 'l' },
    --                 hooks = {
    --                     on_enter = nil,
    --                     on_leave = nil,
    --                 },
    --             },
    --             multiplexer_integration = nil,
    --             disable_multiplexer_nav_when_zoomed = true,
    --             kitty_password = nil,
    --             log_level = 'info',
    --         })
    --         vim.keymap.set('n', '<A-h>', require('smart-splits').resize_left)
    --         vim.keymap.set('n', '<A-j>', require('smart-splits').resize_down)
    --         vim.keymap.set('n', '<A-k>', require('smart-splits').resize_up)
    --         vim.keymap.set('n', '<A-l>', require('smart-splits').resize_right)
    --         vim.keymap.set('n', '<C-h>', require('smart-splits').move_cursor_left)
    --         vim.keymap.set('n', '<C-j>', require('smart-splits').move_cursor_down)
    --         vim.keymap.set('n', '<C-k>', require('smart-splits').move_cursor_up)
    --         vim.keymap.set('n', '<C-l>', require('smart-splits').move_cursor_right)
    --         vim.keymap.set('n', '<leader><leader>h', require('smart-splits').swap_buf_left)
    --         vim.keymap.set('n', '<leader><leader>j', require('smart-splits').swap_buf_down)
    --         vim.keymap.set('n', '<leader><leader>k', require('smart-splits').swap_buf_up)
    --         vim.keymap.set('n', '<leader><leader>l', require('smart-splits').swap_buf_right)
    --     end
    -- },

    -- Vimtex
    {
        'lervag/vimtex',
        config = function()
            vim.g.vimtex_view_method = "mupdf"
            vim.g.vimtex_view_general_options = "--unique file:@pdf\\#src:@line@tex"
            vim.g.vimtex_compiler_method = "latexmk"
            vim.g.vimtex_indent_enabled = 0
            vim.g.vimtex_syntax_enabled = 0
        end,
    },

    -- Treesitter
    --
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        config = function()
            require("nvim-treesitter").setup({
                install_dir = vim.fn.stdpath("data") .. "/site",
            })

            require("nvim-treesitter").install({
                "python",
                "lua",
                "c",
                "bash",
                "latex",
                "cpp",
                "rust",
                "json",
                "toml",
            })
        end,
    },

    -- LSP config
    {
        "neovim/nvim-lspconfig",
    },

    {
        'mrcjkb/rustaceanvim',
        version = '^6', -- Recommended
        lazy = false, -- This plugin is already lazy
    },

    -- colorscheme
    -- {
    --     'projekt0n/github-nvim-theme',
    --     name = 'github-theme',
    --     lazy = false, -- make sure we load this during startup if it is your main colorscheme
    --     priority = 1000, -- make sure to load this before all the other start plugins
    --     config = function()
    --         require('github-theme').setup({
    --             -- ...
    --         })
    --
    --         vim.cmd('colorscheme github_dark_high_contrast')
    --     end,
    -- },
    --
    -- {
    --     "rebelot/kanagawa.nvim",
    --     config = function()
    --         require('kanagawa').setup({
    --             -- ...
    --         })
    --         vim.cmd("colorscheme kanagawa-wave")
    --         -- vim.cmd("colorscheme kanagawa-dragon")
    --         -- vim.cmd("colorscheme kanagawa-lotus")
    --     end,
    -- },
    --
{
    "maxmx03/fluoromachine.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        local fm = require("fluoromachine")

        fm.setup({
            glow = true,
            theme = "fluoromachine",
            transparent = true,
        })

        vim.cmd.colorscheme("fluoromachine")
    end,
},
--
    -- oil
    {
        'stevearc/oil.nvim',
        opts = {},
        -- Optional dependencies
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("oil").setup({
                -- use_default_keymaps = true,
                keymaps = {
                    ["g?"] = "actions.show_help",
                    ["<CR>"] = "actions.select",
                    ["<C-s>"] = "actions.select_vsplit",
                    ["<C-h>"] = "actions.select_split",
                    ["<C-t>"] = "actions.select_tab",
                    ["<C-p>"] = "actions.preview",
                    ["<C-c>"] = "actions.close",
                    ["<C-l>"] = "actions.refresh",
                    ["-"] = "actions.parent",
                    ["_"] = "actions.open_cwd",
                    ["`"] = "actions.cd",
                    ["~"] = "actions.tcd",
                    ["gs"] = "actions.change_sort",
                    ["gx"] = "actions.open_external",
                    ["g."] = "actions.toggle_hidden",
                    ["g\\"] = "actions.toggle_trash",
                },
            })
        end
    },

-- Plenary and harpoon

    'nvim-lua/plenary.nvim',

    -- Telescope
{
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },
    },
    cmd = "Telescope",
    keys = {
        { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
        { "<leader>fh", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
        { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Document symbols" },
        { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
    },
    config = function()
        local telescope = require("telescope")
        telescope.setup({
            defaults = {
                layout_strategy = "horizontal",
                layout_config = {
                    horizontal = {
                        preview_width = 0.55,
                        width = 0.90,
                        height = 0.85,
                    },
                },
                sorting_strategy = "ascending",
                prompt_position = "top",
                file_ignore_patterns = {
                    "%.git/",
                    "__pycache__/",
                    "%.pyc",
                },
            },
        })

        telescope.load_extension("fzf")
    end,
},

    {
        "quarto-dev/quarto-nvim",
        dependencies = {
            "jmbuhr/otter.nvim",
            "nvim-treesitter/nvim-treesitter",
        },
        config=function()
            require('quarto').setup{}
            vim.keymap.set('n', '<leader>qp', require('quarto').quartoPreview, { silent = true, noremap = true })
        end
    },
})

