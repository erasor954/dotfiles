return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,

	opts = {
		picker = { enabled = false },
		explorer = { enabled = false },
		terminal = { enabled = true },
		bigfile = { enabled = true },
		quickfile = { enabled = true },
		bufdelete = { enabled = true },
		words = { enabled = false },
	},

	keys = {
		-- {
		-- 	"<leader>e",
		-- 	function()
		-- 		Snacks.explorer()
		-- 	end,
		-- 	desc = "Toggle File Explorer",
		-- },
		{
			"<c-/>",
			function()
				Snacks.terminal.toggle()
			end,
			desc = "Toggle Terminal",
			mode = { "n", "t" },
		},
		{
			"<leader>tt",
			function()
				Snacks.terminal.toggle()
			end,
			desc = "Toggle Terminal",
		},
		{
			"<leader>tf",
			function()
				Snacks.terminal.toggle(nil, {
					win = {
						position = "float",
						width = 0.99,
						height = 0.99,
						border = "rounded",
					},
				})
			end,
			desc = "Toggle Fullscreen terminal",
		},

		{
			"<leader>bd",
			function()
				Snacks.bufdelete()
			end,
			desc = "Delete Buffer",
		},

		{
			"]r",
			function()
				Snacks.words.jump(1, true)
			end,
			desc = "Next Reference",
		},
		{
			"[r",
			function()
				Snacks.words.jump(-1, true)
			end,
			desc = "Prev Reference",
		},
	},
}
