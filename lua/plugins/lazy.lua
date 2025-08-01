local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

	{ import = "plugins.bullets" },
	{ import = "plugins.blinkcmp" },
	{ import = "plugins.colorscheme" },
	{ import = "plugins.telescope" },
	{ import = "plugins.neo-tree" },
	--{ import = "plugins.conform" },
	{ import = "plugins.dadbod" },
	{ import = "plugins.dashboard" },
	{ import = "plugins.gitsigns" },
	{ import = "plugins.flash" },
	{ import = "plugins.img-clip" },
	{ import = "plugins.mason" },
	{ import = "plugins.markdown-preview" },
	{ import = "plugins.autopair" },
	{ import = "plugins.minifiles" },
	{ import = "plugins.indentscope" },
	{ import = "plugins.noise" },
	{ import = "plugins.nvim-lspconfig" },
	{ import = "plugins.render-markdown" },
	{ import = "plugins.stay-centered" },
	{ import = "plugins.treesitter" },
	{ import = "plugins.notify" },
	{ import = "plugins.non-ls" },
	{ import = "plugins.lsp" },
	{ import = "plugins.dap" },
	{ import = "plugins.lualine" },
	{ import = "plugins.tmuxnavigator" },
	{ import = "plugins.snacks" },
	{ import = "plugins.toggleterm" },

	{
		"rcarriga/nvim-notify",
		config = function()
			vim.notify = require("notify")
		end,
	},
})

-- Lua initialization file
vim.cmd([[colorscheme moonfly]])
