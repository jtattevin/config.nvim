-- Blink for autocompletion tooltip
vim.pack.add({ 'https://github.com/saghen/blink.lib', 'https://github.com/saghen/blink.cmp' })
local blinkCmp = require('blink.cmp')
blinkCmp.build():pwait()
blinkCmp.setup({
  cmdline = {
    completion = {
      menu = {
        auto_show = true
      }
    }
  }
})


