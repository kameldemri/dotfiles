local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Create a group so we can clear them all at once
local general = augroup("General", { clear = true })

-- 1. Highlight text when you yank (copy) it
-- Visual feedback that the copy worked
autocmd("TextYankPost", {
    group = general,
    callback = function()
        vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
    end,
})

-- 2. Return to last cursor position when reopening a file
-- If you close file at line 50, reopening puts you at line 50
autocmd("BufReadPost", {
    group = general,
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local lcount = vim.api.nvim_buf_line_count(0)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- 3. Remove trailing whitespace on save
-- Cleans up files automatically
autocmd("BufWritePre", {
    group = general,
    command = "%s/\\s\\+$//e",
})

-- 4. Don't auto-comment new lines
-- Type // comment, hit Enter, next line won't start with //
autocmd("FileType", {
    group = general,
    command = "set formatoptions-=cro",
})

-- 5. Close certain windows with just 'q'
-- Help, man pages, etc. - press q to quit, no :q needed
autocmd("FileType", {
    group = general,
    pattern = { "help", "man", "qf" },
    callback = function()
        vim.keymap.set("n", "q", ":close<CR>", { buffer = true, silent = true })
    end,
})
