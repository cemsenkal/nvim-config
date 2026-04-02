-- Quit
vim.keymap.set("n", "<C-q>", ":q <cr>", { noremap = true, silent = true })

-- Save&Format
vim.keymap.set({ "n", "i" }, "<C-s>", function()
    vim.lsp.buf.format({ async = false })
    vim.cmd("write")
end)

-- Telesope
vim.keymap.set("n", "<leader>ff", ":Telescope find_files <cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fg", ":Telescope live_grep <cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fb", ":Telescope buffers <cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fh", ":Telescope help_tags <cr>", { noremap = true, silent = true })

-- LSP info
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP Hover Info", noremap = true, silent = true })
vim.keymap.set("i", "<C-h>", vim.lsp.buf.signature_help, { desc = "LSP Signature Help" },
    { noremap = true, silent = true })
vim.keymap.set("n", "<leader>o", vim.lsp.buf.document_symbol, { desc = "Document Symbols" },
    { noremap = true, silent = true })
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" }, { noremap = true, silent = true })
vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "List References" }, { noremap = true, silent = true })

-- Terminal
vim.keymap.set("n", "<C-j>", function()
    vim.cmd("13sp | term")
    vim.api.nvim_win_set_height(0, 12)
    vim.cmd.startinsert()
end)

vim.keymap.set("t", "<C-c>", "<C-\\><C-n>", { noremap = true, silent = true })
vim.keymap.set("t", "<esc>", "<C-\\><C-n>", { noremap = true, silent = true })

-- Moving
vim.keymap.set("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true })

-- Duplicate line
vim.keymap.set("n", "<C-S-Down>", "<Esc>yyp", { noremap = true, silent = true })
vim.keymap.set("n", "<C-S-Up>", "<Esc>yyP", { noremap = true, silent = true })

-- Move line
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { noremap = true, silent = true })
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { noremap = true, silent = true })

vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv`<gv", { noremap = true, silent = true })
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv`>gv", { noremap = true, silent = true })
