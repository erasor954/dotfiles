-- Build hooks MUST be defined before vim.pack.add()
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	--"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",

	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/ibhagwan/fzf-lua",
	--{ src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" },

	"https://github.com/rebelot/kanagawa.nvim",
	"https://github.com/olimorris/onedarkpro.nvim",

    { src = "https://github.com/erikbackman/brightburn.vim", load = false },
	{ src = "https://github.com/slugbyte/lackluster.nvim", load = false },
	{ src = "https://github.com/aktersnurra/no-clown-fiesta.nvim", load = false },
	{ src = "https://github.com/ayu-theme/ayu-vim", load = false },
	{ src = "https://github.com/oskarnurm/koda.nvim", load = false },
	{ src = "https://github.com/ellisonleao/gruvbox.nvim", load = false },
	{ src = "https://github.com/folke/tokyonight.nvim", load = false },
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine", load = false },
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin", load = false },
	{ src = "https://github.com/EdenEast/nightfox.nvim", load = false },

	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/windwp/nvim-autopairs",
	"https://github.com/windwp/nvim-ts-autotag",

	"https://github.com/saghen/blink.lib",
	"https://github.com/saghen/blink.cmp",

	"https://github.com/williamboman/mason.nvim",
	"https://github.com/williamboman/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/stevearc/conform.nvim",
})

require("erasor.plugins.colors")
require("erasor.plugins.lualine")
require("erasor.plugins.treesitter")
require("erasor.plugins.auto_pairs")
require("erasor.plugins.fzf")
--require("erasor.plugins.harpoon")
require("erasor.plugins.completion")
require("erasor.plugins.lsp")
require("erasor.plugins.mason-tools")
require("erasor.plugins.conform")
