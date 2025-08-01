return {
  "rcarriga/nvim-notify",
  config = function()
    local notify = require("notify")

    notify.setup({
      stages = "fade",
      timeout = 5000,
      top_down = false,
      background_colour = "#000000",

      on_open = function(win)
        vim.schedule(function()
          if vim.api.nvim_win_is_valid(win) then
            local width = vim.api.nvim_win_get_width(win)
            local height = vim.api.nvim_win_get_height(win)

            -- Set position to bottom-left
            vim.api.nvim_win_set_config(win, {
              relative = "editor",
              anchor = "SW",
              row = vim.o.lines - 2,
              col = 2,
              width = width,
              height = height,
              style = "minimal",
              border = "single",
            })

            -- 👇 Set transparency (blend) for window
            vim.api.nvim_win_set_option(win, "winblend", 30)
          end
        end)
      end,
    })

    -- 👇 Override default notification method
    vim.notify = notify
  end,
}
