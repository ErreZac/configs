require("settings")
require("keymaps")
require("lazysettings")
require("pluginkeymaps")
require("lsp")
require("neovide")

-- vim.opt.termguicolors = true
-- vim.cmd("colorscheme habamax")

-- Show diagnostic popup on cursor hover
-- local diag_float_grp = vim.api.nvim_create_augroup("DiagnosticFloat", { clear = true })
-- vim.api.nvim_create_autocmd("CursorHold", {
--   callback = function()
--    vim.diagnostic.open_float(nil, { focusable = false })
--   end,
--   group = diag_float_grp,
-- })
