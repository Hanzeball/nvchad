require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "Q", "<nop>")
-- map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
--
-- overwriting the same lines in NvChad mapping file, in order to add timeout_ms
-- even here no way to make it work without it
map("n", "<leader>fm", function()
  require("conform").format { timeout_ms = 999999, lsp_fallback = true }
end, { desc = "custom format files" })

map("i", "<C-l>", function()
  vim.fn.feedkeys(vim.fn["copilot#Accept"](), "")
end, { desc = "Copilot Accept", noremap = true, silent = true })

-- Fugitive mappings
map("n", "<leader>gb", ":Git blame<CR>", { desc = "Git blame" })
map("n", "<leader>gs", ":Git<CR>", { desc = "Git status" })
map("n", "<leader>gd", ":Gdiffsplit<CR>", { desc = "Git diff split" })
map("n", "<leader>gc", ":Git commit<CR>", { desc = "Git commit" })
map("n", "<leader>gp", ":Git push<CR>", { desc = "Git push" })
map("n", "<leader>gl", ":Git log<CR>", { desc = "Git log" })

-- Tiny code-action mappings
vim.keymap.set({ "n", "x" }, "<leader>ca", function()
  require("tiny-code-action").code_action()
end, { desc = "Code action", noremap = true, silent = true })

-- Telescope LSP mappings
local builtin = require "telescope.builtin"
-- Find references
vim.keymap.set("n", "gr", builtin.lsp_references, { desc = "LSP: Find References" })
-- Go to definition (optional)
vim.keymap.set("n", "gd", builtin.lsp_definitions, { desc = "LSP: Go to Definition" })
-- Show implementations
vim.keymap.set("n", "gi", builtin.lsp_implementations, { desc = "LSP: Go to Implementation" })
-- List document symbols (functions, classes, etc.)
vim.keymap.set("n", "<leader>ds", builtin.lsp_document_symbols, { desc = "LSP: Document Symbols" })
