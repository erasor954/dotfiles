local loaded = false
local function ensure_conform()
	if loaded then
		return
	end
	loaded = true

	require("conform").setup({
		formatters_by_ft = {
			lua = { "stylua" },
			java = { "clang-format" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			sh = { "shfmt" },
			bash = { "shfmt" },
			html = { "prettier" },
			css = { "prettier" },
			javascript = { "prettier" },
			typescript = { "prettier" },
			svelte = { "prettier" },
			rust = { "rustfmt" },
		},
		formatters = {
			["clang-format"] = {
				prepend_args = {
					"-style={BasedOnStyle: Google, IndentWidth: 4, ContinuationIndentWidth: 4, AccessModifierOffset: -4}",
				},
			},
			["biome"] = {
				require_cwd = false,
				args = {
					"format",
					"--config-path",
					vim.fn.expand("~/.config/biome"),
					"--stdin-file-path",
					"$FILENAME",
				},
			},
		},
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
	})
end

vim.api.nvim_create_autocmd("BufWritePre", {
	once = true,
	callback = ensure_conform,
})

vim.api.nvim_create_user_command("ConformInfo", function()
	ensure_conform()
	vim.cmd("ConformInfo")
end, {})
