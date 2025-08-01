return {
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      presets = {
        bottom_search = true,
        command_palette = true,
      },
      messages = {
        enabled = true,
        view = "mini",
        view_error = "bottom_right_popup", -- error messages
        view_warn = "bottom_right_popup",  -- warning messages
        view_history = "popup",
        view_search = "virtualtext",
      },
      notify = {
        enabled = false, -- no nvim-notify for errors
      },
      lsp = {
        message = {
          enabled = true,
          view = "mini",
        },
      },
      views = {
        bottom_right_popup = {
          backend = "popup",
          enter = false,
          focusable = false,
          replace = true,
          timeout = 5000,
          position = {
            row = vim.o.lines - 5,
            col = vim.o.columns - 62,
          },
          size = {
            width = 60,
            height = "auto", -- auto-height to fit content
          },
          border = {
            style = "rounded",
          },
          win_options = {
            wrap = true,             -- wrap long lines
            linebreak = true,        -- break at word boundaries
            winblend = 10,
            winhighlight = "Normal:Normal,FloatBorder:FloatBorder",
          },
        },
      },
    },
    config = function(_, opts)
      require("noice").setup(opts)
    end,
  },
}
