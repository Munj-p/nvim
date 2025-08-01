-- Filename: ~/github/dotfiles-latest/neovim/neobean/lua/plugins/mason-nvim.lua

-- https://github.com/williamboman/mason.nvim
-- https://templ.guide/commands-and-tools/ide-support/#neovim--050
-- https://github.com/jonschlinkert/markdown-toc

return {
  "mason-org/mason.nvim",
  opts = {
    ensure_installed = {
      -- Templ support (templ must be in PATH)
      "templ",

      -- HTML/CSS/JS
      "html-lsp",
      "htmx-lsp",
      "tailwindcss-language-server",

      -- Language Servers
      "clangd",     -- C/C++
      "pyright",    -- Python
      "harper-ls",  -- Go templating

      -- Markdown tools
      "markdownlint-cli2",
      "marksman",
      "markdown-toc",

      -- Formatters & Linters
      "stylua",      -- Lua formatter
      "shfmt",       -- Shell script formatter
      "shellcheck",  -- Shell linter
    },
  },
}
