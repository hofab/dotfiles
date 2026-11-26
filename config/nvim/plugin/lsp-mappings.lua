-- lsp-mappings, references/rename/code action use the builtin grr/grn/gra
local opts = { silent = true }

vim.keymap.set("n", "<c-]>", vim.lsp.buf.definition, opts)
vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
vim.keymap.set("n", "<c-k>", vim.lsp.buf.signature_help, opts)
vim.keymap.set("n", "1gD", vim.lsp.buf.type_definition, opts)
vim.keymap.set("n", "g0", vim.lsp.buf.document_symbol, opts)
vim.keymap.set("n", "gW", vim.lsp.buf.workspace_symbol, opts)

vim.keymap.set("n", "<leader>dl", vim.diagnostic.setloclist, opts)
vim.keymap.set("n", "<leader>dn", function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)
vim.keymap.set("n", "<leader>dp", function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
