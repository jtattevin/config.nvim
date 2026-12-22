vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope-fzf-native.nvim",
	"https://github.com/nvim-telescope/telescope.nvim"
})

-- Install ripgrep
if vim.fn.executable("rg") == 0 then
	vim.system({ "cargo", "install", "ripgrep" }, {}, function(result)
            vim.schedule(function()
                if result.code == 0 then
                    vim.notify("ripgrep was installed")
                else
                    vim.notify("Error : " .. result.stderr, vim.log.levels.ERROR)
                end
            end)
        end)
end

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Telescope keymaps' })
