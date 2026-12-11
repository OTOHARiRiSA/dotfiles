vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.autoindent = true

vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.textwidth = 80
vim.opt.colorcolumn = "+1"
vim.opt.wrap = false
vim.opt.scrolloff = 1
vim.opt.sidescrolloff = 1
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.showmode = true
vim.opt.list = true
vim.opt.listchars = {
    tab = "» ",
    trail = "·",
    nbsp = "␣",
}

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true

vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.mouse = "a"

-- plugins

-- manager
vim.pack.add({
    {
        src = "https://github.com/catppuccin/nvim",
        name = "catppuccin",
    },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/tpope/vim-rsi",
})

-- theme
vim.cmd.colorscheme("catppuccin")

-- tree-sitter
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "cpp", "python", "rust", "lua" },
    callback = function()
        vim.treesitter.start()
    end,
})

-- mason
require("mason").setup()

-- lsp

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                library = { vim.env.VIMRUNTIME },
            },
        },
    },
})

vim.lsp.enable({
    "clangd",
    "rust_analyzer",
    "pyright",
    "lua_ls",
})

-- completion
vim.opt.completeopt = {
    "menu",
    "menuone",
    "noselect",
    "popup",
}

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)

        if client and client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, ev.buf, {
                autotrigger = true,
            })
        end
    end,
})

-- diagonostic
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    severity_sort = true,
})

-- lualine
require("lualine").setup({
    options = {
        theme = "auto",
        icons_enabled = true,
        globalstatus = true,
    },
})

vim.opt.showmode = false

-- autopairs
require("nvim-autopairs").setup({
    check_ts = true,
})

-- gitsigns
require("gitsigns").setup()
