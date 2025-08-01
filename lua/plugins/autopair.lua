return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	config = function()
		local npairs = require("nvim-autopairs")

		npairs.setup({
			check_ts = true,
			disable_filetype = { "TelescopePrompt", "markdown" },
		})

		local Rule = require("nvim-autopairs.rule")

		-- Auto pair < and > for selected filetypes
		npairs.add_rules({
			Rule("<", ">", { "html", "xml", "javascript", "typescriptreact", "tsx", "jsx" }):with_move(function(opts)
				return opts.char == ">"
			end):with_pair(function(opts)
				-- Prevent pairing inside already-closed tags
				local next_char = opts.line:sub(opts.col, opts.col)
				return next_char ~= ">"
			end),
		})
	end,
}
