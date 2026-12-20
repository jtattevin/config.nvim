-- Theme Darcula
vim.pack.add({ "https://github.com/xiantang/darcula-dark.nvim" })
vim.cmd.colorscheme("darcula-dark")

-- Enable line numbers
vim.wo.number=true



-- Rainbow highlight
vim.pack.add({
  'https://github.com/saghen/blink.lib',
  { src = 'https://github.com/saghen/blink.pairs', version = vim.version.range('*') },
})
local blinkPair = require("blink.pairs")
blinkPair.build():pwait(60000)
blinkPair.setup()

