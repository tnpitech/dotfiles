require("mini.ai").setup()
require("mini.surround").setup()
require("mini.notify").setup()
require("mini.pairs").setup()
require("mini.git").setup()
require("mini.indentscope").setup()
require("mini.diff").setup({
  view = {
    style = "sign",
    signs = { add = "┃", change = "┃", delete = "┃" }
  },
})
require("mini.icons").setup({
  file = {
    ["go.mod"] = { glyph = "󰟓", hl = "GoModSumIcon" },
    ["go.sum"] = { glyph = "󰟓", hl = "GoModSumIcon" },
  },
})
vim.api.nvim_set_hl(0, "GoModSumIcon", { fg = "#ff5f7f" })
MiniIcons.mock_nvim_web_devicons()
