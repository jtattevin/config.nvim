-- Git companions
vim.pack.add({"https://github.com/Darkskittlz/GitCompanion"})
require("gitcompanion").setup()


vim.keymap.set('n', '<C-k>', '<Cmd>GitCompanion<CR>', { desc = 'Show git modal' })
