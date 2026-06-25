local opt = vim.opt
local g = vim.g

-- Visual
opt.number = true
opt.relativenumber = true
opt.cursorline = true
-- opt.colorcolumn = "80"
opt.signcolumn = "yes"         -- Prevents text shifting
opt.scrolloff = 3              -- Reduced from 8 (less aggressive)
opt.wrap = false
opt.termguicolors = true
opt.laststatus = 3             -- One global statusline
opt.showmode = false           -- We'll use statusline instead
opt.ruler = false              -- Yes, disable this (redundant)

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true            -- Changed to true (you clear it with Esc)

-- Behavior
opt.clipboard = "unnamedplus"
opt.undofile = true            -- Persistent undo between sessions
opt.swapfile = false
opt.updatetime = 250           -- Faster plugin response
opt.timeoutlen = 300           -- Faster key sequences

-- Whitespace visibility
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Disable unused providers (faster startup)
g.loaded_python3_provider = 0
g.loaded_ruby_provider = 0
g.loaded_perl_provider = 0
g.loaded_node_provider = 0
