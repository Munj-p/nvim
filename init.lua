require("keymaps")
require("options")
require("plugins.lazy")
require("plugins.keymaps")

-- Disable search highlight in Neo-tree and Telescope
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "neo-tree", "TelescopePrompt", "TelescopeResults" },
  callback = function()
    vim.opt_local.hlsearch = false
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*", -- or a specific pattern like "*.log", "COMMIT_EDITMSG", etc.
  callback = function()
    vim.bo.modifiable = true
  end,
})
 

