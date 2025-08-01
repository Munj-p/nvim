vim.g.mapleader = " "

vim.keymap.set("n", "<leader>n", ":bn<cr>")
vim.keymap.set("n", "<leader>p", ":bp<cr>")
vim.keymap.set("n", "<leader>x", ":bd<cr>")
vim.keymap.set("n", "<leader>h", ":set hlsearch!<CR>")
vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "💾 Save file" })

vim.keymap.set("n", "<leader>r", function()
	vim.cmd("w") -- Save the file

	local fname = vim.fn.expand("%:p") -- Absolute file path
	local ft = vim.bo.filetype

	local file_no_ext = vim.fn.expand("%:t"):gsub("%.%w+$", "")

	local cmd_by_ft = {
		python = "python3 " .. fname,
		lua = "lua " .. fname,
		javascript = "node " .. fname,
		sh = "bash " .. fname,
		c = "gcc " .. fname .. " -o /tmp/a.out && /tmp/a.out",
		cpp = "g++ " .. fname .. " -o /tmp/a.out && /tmp/a.out",
		go = "go run " .. fname,
		rust = "cargo run",
		java = "javac " .. fname .. " && java " .. file_no_ext,
	}

	local cmd = cmd_by_ft[ft]
	if not cmd then
		vim.notify("🚫 No run command for filetype: " .. ft, vim.log.levels.WARN)
		return
	end

	-- Send command to tmux pane 1 (bottom)
	os.execute('tmux send-keys -t 1 "' .. cmd .. '" Enter')
end, { desc = "Run file in tmux bottom pane" })
