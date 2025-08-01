return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
		lazy = false,
		opts = {
			filesystem = {
				bind_to_cwd = false,
				follow_current_file = { enabled = true },
				use_libuv_file_watcher = true,
				filtered_items = {
					visible = true,
					hide_dotfiles = false,
					hide_gitignored = false,
				},
			},
			window = {
				mappings = {
					["u"] = "navigate_up",
					["<leader>.."] = function(state)
						local current_root = state.path
						local parent = vim.fn.fnamemodify(current_root, ":h")
						require("neo-tree.ui.renderer").focus_node(state, parent)
						require("neo-tree.sources.manager").refresh("filesystem")
					end,
				},
			},
			default_component_configs = {
				icon = {
					folder_closed = "",
					folder_open = "",
					folder_empty = "",
					default = "",
					highlight = "NeoTreeFileIcon",
				},
			},
		},
		config = function(_, opts)
			require("nvim-web-devicons").setup({ default = true })
			require("neo-tree").setup(opts)
		end,
	},
}
