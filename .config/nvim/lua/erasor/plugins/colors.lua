require("onedarkpro").setup()

require("kanagawa").setup({
	theme = "dragon",
	overrides = function(colors)
		local palette = colors.palette
		local theme = colors.theme

		return {
			["Keyword"] = { fg = palette.dragonRed },
			["@keyword"] = { fg = palette.dragonRed },
			["@keyword.function"] = { fg = palette.dragonRed, bold = true },
			["@keyword.return"] = { fg = palette.dragonRed },
			["@keyword.coroutine"] = { fg = palette.dragonRed },
			["Statement"] = { fg = palette.dragonRed },
			["Conditional"] = { fg = palette.dragonRed },
			["Repeat"] = { fg = palette.dragonRed },

			["@variable.builtin"] = { fg = theme.ui.fg },

			["@lsp.type.variable"] = { link = "@variable" },
			["@lsp.mod.defaultLibrary"] = {},
			["@lsp.typemod.variable.defaultLibrary"] = { fg = theme.ui.fg },
			["@lsp.typemod.function.defaultLibrary"] = { link = "Function" },

			["@property"] = { fg = palette.dragonWhite },
			["@variable.member"] = { fg = palette.dragonWhite },
		}
	end,
})

local lazy_themes = {
	brightburn = function()
		vim.cmd.packadd("brightburn.vim")
	end,
	lackluster = function()
		vim.cmd.packadd("lackluster.nvim")
	end,
	["lackluster-hack"] = function()
		vim.cmd.packadd("lackluster.nvim")
	end,
	["lackluster-mint"] = function()
		vim.cmd.packadd("lackluster.nvim")
	end,
	["no-clown-fiesta"] = function()
		vim.cmd.packadd("no-clown-fiesta.nvim")
	end,
	ayu = function()
		vim.cmd.packadd("ayu-vim")
	end,
	koda = function()
		vim.cmd.packadd("koda.nvim")
		require("koda").setup({
			styles = {
				functions = { bold = false },
				comments = { italic = true },
			},
			colors = {
				bg = "#131313",
				func = "#9CBFE7",
				string = "#98bb6c",
			},
		})
	end,
	gruvbox = function()
		vim.cmd.packadd("gruvbox.nvim")
		require("gruvbox").setup({
			terminal_colors = true,
			undercurl = true,
			underline = false,
			bold = true,
			italic = {
				strings = false,
				emphasis = false,
				comments = false,
				operators = false,
				folds = false,
			},
			strikethrough = true,
			invert_selection = false,
			invert_signs = false,
			invert_tabline = false,
			invert_intend_guides = false,
			inverse = true,
			contrast = "",
			palette_overrides = {},
			overrides = {},
			dim_inactive = false,
			transparent_mode = false,
		})
	end,
	tokyonight = function()
		vim.cmd.packadd("tokyonight.nvim")
		require("tokyonight").setup({
			style = "storm",
			transparent = true,
			terminal_colors = true,
			styles = {
				comments = { italic = false },
				keywords = { italic = false },
				sidebars = "dark",
				floats = "dark",
			},
		})
	end,
	["rose-pine"] = function()
		vim.cmd.packadd("rose-pine")
		require("rose-pine").setup({
			styles = {
				italic = false,
			},
		})
	end,
	catppuccin = function()
		vim.cmd.packadd("catppuccin")
		require("catppuccin").setup({
			transparent_background = true,
			integrations = { telescope = true, treesitter = true },
		})
	end,
	nightfox = function()
		vim.cmd.packadd("nightfox.nvim")
		require("nightfox").setup({
			palettes = {
				carbonfox = {
					red = "#c47a95",
					green = "#78a280",
					blue = "#7398b5",
					yellow = "#bba377",
					magenta = "#a37fa4",
					cyan = "#72a1a1",
					orange = "#bd846b",
				},
			},
		})
	end,
}

vim.api.nvim_create_autocmd("ColorSchemePre", {
	callback = function(ev)
		local name = ev.match
		local loader = lazy_themes[name]
			or (name:match("^tokyonight") and lazy_themes.tokyonight)
			or (name:match("^catppuccin") and lazy_themes.catppuccin)
			or (name:match("^rose%-pine") and lazy_themes["rose-pine"])
			or (name:match("fox$") and lazy_themes.nightfox)

		if loader then
			loader()
		end
	end,
})

local theme_file = vim.fn.expand("~/.local/state/wezterm_theme_mode")
local function sync_theme()
	local f = io.open(theme_file, "r")
	if not f then
		vim.o.background = "dark"
		vim.cmd.colorscheme("kanagawa-dragon")
		return
	end

	local mode = f:read("*a"):gsub("%s+", "")
	f:close()

	if mode == "light" then
		vim.o.background = "light"
		vim.cmd.colorscheme("onelight")
	else
		vim.o.background = "dark"
		vim.cmd.colorscheme("kanagawa-dragon")
	end
end

sync_theme()

local w = vim.uv.new_fs_event()
local function watch_theme_file()
	if not w or not vim.uv.fs_stat(theme_file) then
		return
	end
	w:start(theme_file, {}, function(err)
		if err then
			return
		end
		vim.schedule(function()
			sync_theme()
			w:stop()
			watch_theme_file()
		end)
	end)
end
watch_theme_file()
