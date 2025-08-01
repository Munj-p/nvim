-- ~/.config/nvim/lua/plugins/toggleterm.lua
return {
	"akinsho/toggleterm.nvim",
	version = "*",
	lazy = false, -- 👈 force load immediately
	config = function()
		require("toggleterm").setup({
			open_mapping = [[<F6>]],
			direction = "float",
		})
		vim.keymap.set("n", "<F6>", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
	end,
}
