local gh = function(x) return 'https://github.com/' .. x end

vim.pack.add {
    -- colorscheme
    {
	src = gh('catppuccin/nvim'),
	name = "cattpuccin"
    },
    -- treesitter
    {
	src = gh("nvim-treesitter/nvim-treesitter")
    },
    -- fzf
    {
	src = gh("ibhagwan/fzf-lua")
    },
    -- mason
    {
	src = gh("mason-org/mason.nvim")
    },
    -- lspconfigs
    {
	src = gh("neovim/nvim-lspconfig")
    },
    -- blink.cmp
    {
	src = "https://github.com/saghen/blink.cmp",
	version = vim.version.range("^1")
    },
    -- plenary
    {
	src = gh("nvim-lua/plenary.nvim")
    },
    -- harpoon
    {
	src = gh("theprimeagen/harpoon")
    },
    -- whichkey
    {
	src = gh("folke/which-key.nvim")
    },
    -- autopairs
    {
	src = gh("windwp/nvim-autopairs")
    },
}

require("nvim-autopairs").setup({})

require("mason").setup({})

require('blink.cmp').setup({
    fuzzy = { implementation = 'prefer_rust_with_warning' },
    signature = { enabled = true },
    keymap = {
        preset = "default",
        ["<C-d>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-y>"] = { "select_and_accept" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-b>"] = { "scroll_documentation_down", "fallback" },
        ["<C-f>"] = { "scroll_documentation_up", "fallback" },
        ["<C-l>"] = { "snippet_forward", "fallback" },
        ["<C-h>"] = { "snippet_backward", "fallback" },
    },

    appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "normal",
    },

    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
        }
    },

    cmdline = {
        keymap = {
            preset = 'inherit',
            ['<CR>'] = { 'accept_and_enter', 'fallback' },
        },
    },

    sources = { default = { "lsp" } }
})
