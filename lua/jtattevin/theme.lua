-- Theme Darcula
vim.pack.add({ "https://github.com/xiantang/darcula-dark.nvim" })
vim.cmd.colorscheme("darcula-dark")

-- Enable line numbers
vim.wo.number=true

-- Indentation guide
vim.pack.add({"https://github.com/lukas-reineke/indent-blankline.nvim"})
local highlight = {
    "RainbowRed",
    "RainbowYellow",
    "RainbowBlue",
    "RainbowOrange",
    "RainbowGreen",
    "RainbowViolet",
    "RainbowCyan",
}

local hooks = require "ibl.hooks"
-- create the highlight groups in the highlight setup hook, so they are reset
-- every time the colorscheme changes
hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
    vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
    vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
    vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
    vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
    vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
    vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
    vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
end)

require("ibl").setup { indent = { highlight = highlight } }

-- Git signs
vim.pack.add({"https://github.com/lewis6991/gitsigns.nvim"})

-- Tabs, as understood by any other editor.
vim.pack.add({
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/romgrk/barbar.nvim"
})

-- Guess indentation
vim.pack.add({"https://github.com/nmac427/guess-indent.nvim"})
require('guess-indent').setup()

-- Lualine for status bar
vim.pack.add({"https://github.com/nvim-lualine/lualine.nvim"})
require("lualine").setup()
