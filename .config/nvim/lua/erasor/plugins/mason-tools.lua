require("mason-tool-installer").setup({
	ensure_installed = {
		"stylua",
		"shellcheck",
		"shfmt",
		"clang-format",
	},
})
