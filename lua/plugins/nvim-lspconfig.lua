-- Filename: ~/github/dotfiles-latest/neovim/neobean/lua/plugins/nvim-lspconfig.lua

return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },

    servers = {
      harper_ls = {
        enabled = true,
        filetypes = { "markdown" },
        settings = {
          ["harper-ls"] = {
            userDictPath = "~/github/dotfiles-latest/neovim/neobean/spell/en.utf-8.add",
            fileDictPath = "",

            linters = {
              SpellCheck = true,
              SpelledNumbers = false,
              AnA = true,
              SentenceCapitalization = true,
              UnclosedQuotes = true,
              WrongQuotes = false,
              LongSentences = true,
              RepeatedWords = true,
              Spaces = true,
              Matcher = true,
              CorrectNumberSuffix = true,
              ToDoHyphen = false,
            },

            codeActions = {
              ForceStable = false,
            },

            markdown = {
              IgnoreLinkTitle = true,
            },

            diagnosticSeverity = "hint",
            isolateEnglish = false,
            dialect = "American",
            maxFileLength = 120000,
          },
        },
      },
    },
  },

  config = function(_, opts)
    local lspconfig = require("lspconfig")

    -- Setup servers using opts.servers
    for server, server_opts in pairs(opts.servers) do
      if server_opts.enabled ~= false then
        lspconfig[server].setup(server_opts)
      end
    end

    -- Auto show diagnostics on hover
    vim.o.updatetime = 500
    vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
      callback = function()
        vim.diagnostic.open_float(nil, {
          focusable = false,
          close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
          border = "rounded",
          source = "always",
          prefix = " ",
          scope = "cursor",
        })
      end,
    })
  end,
}
