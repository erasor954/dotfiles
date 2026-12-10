vim.api.nvim_create_autocmd("InsertEnter", {
	once = true,
	callback = function()
		require("nvim-autopairs").setup({
			check_ts = true,
		})
		require("nvim-ts-autotag").setup()
	end,
})
