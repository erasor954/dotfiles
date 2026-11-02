require("erasor.set")
require("erasor.remap")
require("erasor.plugins_setup")

if vim.g.neovide then
	-- Disable smooth cursor movement (instant jump like normal terminal)
	vim.g.neovide_cursor_animation_length = 0

	-- Disable cursor trail / particle effects
	vim.g.neovide_cursor_trail_size = 0
	vim.g.neovide_cursor_vfx_mode = ""

	-- Disable smooth scrolling (optional: makes scroll behavior instant)
	vim.g.neovide_scroll_animation_length = 0
end
