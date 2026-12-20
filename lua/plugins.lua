return {
    { 'RRethy/nvim-base16' },
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {}
    },
    {
        -- requires nvim >= 0.12, tree-sitter-cli and a C compiler
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter').install({ "c", "lua", "vim", "vimdoc", "rust", "cpp", "go" })
            -- main no longer enables highlighting; start it for any filetype with an installed parser
            vim.api.nvim_create_autocmd('FileType', {
                callback = function(ev)
                    pcall(vim.treesitter.start, ev.buf)
                end,
            })
        end
    },
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            local builtin = require('telescope.builtin')
            local telescope = require('telescope')
            vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
            vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
            --vim.keymap.set('n', '<leader>fb', builtin.buffers, {})
            vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})
            vim.keymap.set('n', '<leader>fs', builtin.grep_string, {})
            vim.keymap.set('n', '<leader>fd', builtin.diagnostics, {})

            telescope.setup({
                defaults = {
                    file_ignore_patterns = { "target", "node_modules", "build" },
                    layout_strategy = "horizontal",
                    layout_config = { prompt_position = "top" },
                    sorting_strategy = "ascending",
                    winblend = 0,
                }
            })
        end,
    },
    {
        "nvim-neo-tree/neo-tree.nvim",
        version = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
            "MunifTanjim/nui.nvim",
            -- "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
        },
        config = function()
            vim.keymap.set('n', '<leader>fb', ":Neotree filesystem reveal float<CR>", {})
        end
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps (which-key)",
            },
        },
    },
    {
        "Vigemus/iron.nvim",
        ft = "python",
        config = function()
            local common = require("iron.fts.common")
            require("iron.core").setup({
                config = {
                    scratch_repl = true,
                    repl_definition = {
                        python = {
                            command = { "uv", "run", "ipython", "--no-autoindent" },
                            format = common.bracketed_paste_python,
                            block_dividers = { "# %%", "#%%" },
                        },
                    },
                    repl_open_cmd = require("iron.view").split.vertical.botright(0.4),
                },
                keymaps = {
                    toggle_repl = "<leader>rr",
                    send_code_block_and_move = "<leader>rc", -- run cell, jump to next
                    send_line = "<leader>rl",
                    visual_send = "<leader>rv",
                    interrupt = "<leader>ri",
                    exit = "<leader>rq",
                },
            })
        end,
    }
    --[[use {
        "zbirenbaum/copilot.lua",
        cmd = "copilot",
        event = "insertenter",
         config = function()
            require("copilot").setup({
                suggestion = { enabled = false },
                panel = { enabled = false },
            })
        end
    }]]--
    --[[use {
        "zbirenbaum/copilot-cmp",
        after = { "copilot.lua" },
        config = function ()
            require("copilot_cmp").setup()
        end
    }]]--
}
