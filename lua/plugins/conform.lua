return {
  "stevearc/conform.nvim",
  optional = true,
  opts = function(_, opts)
    opts.formatters_by_ft = {
      markdown = { "prettier" },
      gitcommit = { "indent" },
      text = { "indent" },
      rst = { "indent" },
    }

    opts.formatters = {
      indent = {
        meta = {
          url = "builtin",
          description = "Indent using Neovim's = operator (gg=G)",
        },
        format = function(bufnr)
          vim.api.nvim_buf_call(bufnr, function()
            vim.cmd("silent! normal! gg=G")
          end)
        end,
      },
      prettier = {
        command = "prettier", -- assumes it's in your PATH (via Mason or system)
        args = { "--stdin-filepath", "$FILENAME" },
        stdin = true,
      },
    }

    -- Auto-format only selected text-based files on InsertLeave
    vim.api.nvim_create_autocmd("InsertLeave", {
      callback = function(args)
        local ft = vim.bo[args.buf].filetype
        local enabled = { markdown = true, gitcommit = true, text = true, rst = true }
        if enabled[ft] then
          require("conform").format({ async = false, bufnr = args.buf })
        end
      end,
    })
  end,
}
