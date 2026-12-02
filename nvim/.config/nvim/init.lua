--
-- ███╗   ██╗ ███████╗ ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗
-- ████╗  ██║ ██╔════╝██╔═══██╗ ██║   ██║ ██║ ████╗ ████║
-- ██╔██╗ ██║ █████╗  ██║   ██║ ██║   ██║ ██║ ██╔████╔██║
-- ██║╚██╗██║ ██╔══╝  ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║
-- ██║ ╚████║ ███████╗╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║
-- ╚═╝  ╚═══╝ ╚══════╝ ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝
--
-- Morten Bojsen-Hansen <morten@alas.dk>
-- Requires nvim 0.13 or newer.

vim.o.expandtab = true -- Expand tabs to spaces.
vim.opt.tabstop = 4 -- Set the number of spaces a TAB counts for.
vim.opt.shiftwidth = 0 -- Use tabstop value.
vim.opt.scrolloff = 10 -- Minimum number of screen lines to keep above and below the cursor.
vim.opt.cursorline = true -- Highlight line under the cursor.
vim.opt.ignorecase = true -- Ignore case in searches.
vim.opt.backup = false
vim.opt.undofile = true -- Persistent undo.
vim.opt.wrap = false -- Disable wrapping of lines.
vim.g.mapleader = "," -- Set <Leader>.
vim.g.maplocalleader = "," -- Set <LocalLeader>.
vim.opt.winborder = "rounded"
-- vim.opt.wildmode = { list = { "longest", "full" }
-- vim.o.wildmode=noselect
-- vim.o.wildmode="list:longest,full"

vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.nvim' },
    { src = "https://github.com/stevearc/oil.nvim", },
    { src = "https://github.com/yazeed1s/minimal.nvim", },
    { src = "https://github.com/saghen/blink.lib" },
    { src = "https://github.com/saghen/blink.cmp" },
    { src = "https://github.com/williamboman/mason.nvim", },
    { src = "https://github.com/williamboman/mason-lspconfig.nvim", },
    { src = "https://github.com/neovim/nvim-lspconfig", },
})

require("mason").setup()
require("mason-lspconfig").setup()
require("oil").setup()
require('mini.pick').setup({
    mappings = {
        move_down = '<C-j>',
        move_up = '<C-k>',
    },
})
require('mini.extra').setup()
require('mini.diff').setup()
require('mini.git').setup()
require("blink.cmp").build():pwait()
require("blink.cmp").setup({
    fuzzy = { implementation = "rust" }
})

vim.cmd("colorscheme minimal-base16")
-- vim.cmd.colorscheme = "minimal-base16"

vim.keymap.set('n', '<Leader>sf', MiniPick.builtin.files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<Leader>sb', MiniPick.builtin.buffers, { desc = '[S]earch [B]uffers' })
vim.keymap.set('n', '<Leader>sh', MiniPick.builtin.help, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<Leader>sw', function() MiniPick.builtin.grep({ pattern = vim.fn.expand('<cword>') }) end, { desc = '[S]earch current [W]ord' })
vim.keymap.set('n', '<Leader>sg', MiniPick.builtin.grep_live, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<Leader>sd', function() MiniExtra.pickers.diagnostic() end, { desc = '[S]earch [D]iagnostics' })

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("n", "<Leader>t", function()
    vim.cmd.vnew()
    vim.cmd.terminal()
    vim.cmd.wincmd("J")
    vim.api.nvim_win_set_height(0, 15)
end, { desc = "[T]erminal" })
