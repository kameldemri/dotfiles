local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ESSENTIAL: Leader keys must be set first
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- YOUR REQUEST: jk to escape insert mode
map("i", "jk", "<Esc>", opts)
-- Also add kj as backup (muscle memory sometimes hits wrong order)
map("i", "kj", "<Esc>", opts)

-- ESSENTIAL: Better navigation
-- H = start of line, L = end of line (faster than ^ and $)
map("n", "H", "^", opts)
map("n", "L", "$", opts)

-- ESSENTIAL: Clear search highlights with Escape
-- After you search with /, matches stay highlighted. This clears them.
map("n", "<Esc>", ":nohl<CR>", opts)

-- ESSENTIAL: Window management
-- <leader>v = vertical split, <leader>s = horizontal split
map("n", "<leader>v", ":vsplit<CR>", opts)
map("n", "<leader>s", ":split<CR>", opts)
-- Navigate splits with Ctrl + hjkl (like tmux/terminal)
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- ESSENTIAL: Buffer management
-- Tab = next file, Shift-Tab = previous file
map("n", "<Tab>", ":bnext<CR>", opts)
map("n", "<S-Tab>", ":bprev<CR>", opts)
-- <leader>x = close current file
map("n", "<leader>x", ":bd<CR>", opts)

-- ESSENTIAL: Quick save/quit
map("n", "<leader>w", ":w<CR>", opts)      -- Save
map("n", "<leader>q", ":q<CR>", opts)      -- Quit
map("n", "<leader>Q", ":qa!<CR>", opts)    -- Force quit all

-- ESSENTIAL: Edit config easily
map("n", "<leader>ev", ":e $MYVIMRC<CR>", opts)   -- Edit init.lua
map("n", "<leader>sv", ":source $MYVIMRC<CR>", opts) -- Reload config

-- OPTIONAL BUT RECOMMENDED: Better indenting in visual mode
-- > and < indent lines, this keeps selection active so you can indent more
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- OPTIONAL: Move lines up/down with Alt+j/k
-- Useful for reordering code without cut/paste
map("n", "<A-j>", ":m .+1<CR>==", opts)
map("n", "<A-k>", ":m .-2<CR>==", opts)
map("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
map("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)