-- Enable phpactor
if vim.fn.executable("phpactor.phar") == 0 then
    local bin_dir = os.getenv( "HOME" ) .. "/.local/bin"
    vim.fn.mkdir(bin_dir, "p")
    vim.system({"curl","-fLo",bin_dir .. "/phpactor.phar","https://github.com/phpactor/phpactor/releases/latest/download/phpactor.phar"}, {}, function(result)
        vim.schedule(function()
            if result.code ~= 0 then
                vim.notify("Failed to download Phpactor: " .. (result.stderr or ""), vim.log.levels.ERROR)
                return
            end

            local ok, err = vim.uv.fs_chmod(bin_dir .. "/phpactor.phar", tonumber("755", 8))
            if not ok then
                vim.notify("Failed to chmod Phpactor: " .. tostring(err), vim.log.levels.ERROR)
                return
            end

            vim.notify("Phpactor installed successfully")
            vim.lsp.enable("phpactor")
        end)
    end)
else
  vim.lsp.enable('phpactor')
end

-- Enable online quickfix
vim.diagnostic.config({ virtual_text=true })

-- Alt+Enter to show quickfix
vim.keymap.set({ "n", "i", "v" }, "<M-CR>", function()
  vim.lsp.buf.code_action({ context = { only = { "quickfix" } } })
end, { desc = "LSP Quickfix" })


