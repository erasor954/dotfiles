require("fzf-lua").setup({
	keymap = {
		fzf = {
			["ctrl-j"] = "down",
			["ctrl-k"] = "up",
			["ctrl-h"] = "parent-dir",
			["backspace"] = "parent-dir",
		},
	},
	winopts = {
		preview = {
			-- default = "bat",
			layout = "flex",
		},
	},
})

vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "[F]zfLua [F]iles" })
vim.keymap.set("n", "<leader>fa", "<cmd>FzfLua git_files<cr>", { desc = "[F]zfLua [A]ll files in git repo" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "[F]zfLua [B]uffers" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "[F]zfLua [G]rep" })
vim.keymap.set("n", "<leader>ca", "<cmd>FzfLua lsp_code_actions<cr>", { desc = "[C]ode [A]ctions" })
