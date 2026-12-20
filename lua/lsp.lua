-- Enable phpactor
vim.lsp.enable('phpactor')

-- Enable online quickfix
vim.diagnostic.config({ virtual_text=true })

-- Alt+Enter to show quickfix
vim.keymap.set({ "n", "i", "v" }, "<M-CR>", function()
  vim.lsp.buf.code_action({ context = { only = { "quickfix" } } })
end, { desc = "LSP Quickfix" })


