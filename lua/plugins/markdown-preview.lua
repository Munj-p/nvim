
-- Filename: ~/github/dotfiles-latest/neovim/neobean/lua/plugins/markdown-preview.lua

return {
  "iamcco/markdown-preview.nvim",
  ft = { "markdown" }, -- Load plugin only for Markdown files
  build = function() vim.fn["mkdp#util#install"]() end, -- Required step to install binaries
  keys = {
    {
      "<leader>mp",
      "<cmd>MarkdownPreviewToggle<cr>",
      desc = "Markdown Preview",
    },
  },
  init = function()
    -- Use plain filename as page title (no ugly symbols)
    vim.g.mkdp_page_title = "${name}"
  end,
}

