vim.g.mapleader = " "

vim.opt.clipboard = "unnamedplus"
vim.o.number = true
vim.o.relativenumber = true
vim.o.expandtab = true       -- spaces instead of tabs
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.clipboard = "unnamedplus"  -- use system clipboard
vim.o.showtabline = 2
vim.o.background = "dark"

vim.pack.add({
    "https://github.com/ellisonleao/gruvbox.nvim",
    "https://github.com/nanozuki/tabby.nvim",
    "https://github.com/neovim/nvim-lspconfig",

    { src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = vim.version.range("3") },
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/MunifTanjim/nui.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
})

vim.lsp.enable({ 'rust_analyzer', 'clangd' })

vim.diagnostic.config({
    underline = true,       -- squiggles under the problem (on by default)
    virtual_text = true,    -- message at the end of the line
    severity_sort = true,   -- errors take priority over warnings
    float = { border = 'rounded', source = true },
})

vim.o.updatetime = 500    -- delay in ms
vim.api.nvim_create_autocmd('CursorHold', {
    callback = function()
        vim.diagnostic.open_float({ focus = false, scope = 'cursor' })
    end,
})

vim.cmd.colorscheme("gruvbox")
require("tabby").setup()
require("neo-tree").setup({
    window = { width = 30 },
})

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle file tree" })

vim.api.nvim_create_autocmd({ 'InsertLeave' }, {
    nested = true, -- lets the save trigger rust-analyzer's check
    command = 'silent! update',
})

vim.api.nvim_create_autocmd('BufWritePre', {
    pattern = '*.rs',
    callback = function()
        vim.lsp.buf.format({ name = 'rust_analyzer' })
    end,
})

vim.o.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  command = "checktime",
})
