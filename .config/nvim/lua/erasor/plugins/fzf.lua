vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "[F]zfLua [F]iles" })
vim.keymap.set("n", "<leader>fa", "<cmd>FzfLua git_files<cr>", { desc = "[F]zfLua [A]ll files in git repo" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "[F]zfLua [B]uffers" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "[F]zfLua [G]rep" })
vim.keymap.set("n", "<leader>ca", "<cmd>FzfLua lsp_code_actions<cr>", { desc = "[C]ode [A]ctions" })

local arglist_dir = vim.fn.stdpath("data") .. "/arglists"
vim.fn.mkdir(arglist_dir, "p")

local function arglist_file()
	local root = vim.fs.root(0, { ".git" }) or vim.fn.getcwd()
	return arglist_dir .. "/" .. root:gsub("[^%w_-]", "_") .. ".json"
end

local function save_arglist()
	if vim.g.arglist_cli_override then
		return
	end
	local f = io.open(arglist_file(), "w")
	if f then
		f:write(vim.json.encode(vim.fn.argv()))
		f:close()
	end
end

local function restore_arglist()
	if vim.fn.argc() > 0 then
		vim.g.arglist_cli_override = true
		return
	end
	local f = io.open(arglist_file(), "r")
	if not f then
		return
	end
	local ok, saved = pcall(vim.json.decode, f:read("*a"))
	f:close()
	if ok and type(saved) == "table" and #saved > 0 then
		local existing = vim.tbl_filter(function(p)
			return vim.uv.fs_stat(p) ~= nil
		end, saved)
		if #existing > 0 then
			vim.cmd("silent! argadd " .. table.concat(vim.tbl_map(vim.fn.fnameescape, existing), " "))
		end
	end
end

vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = restore_arglist,
})

vim.api.nvim_create_autocmd({ "VimLeavePre", "DirChanged" }, {
	callback = save_arglist,
})
local function edit_arglist()
	local args = vim.fn.argv()
	local buf = vim.api.nvim_create_buf(false, true)
	local lines = vim.tbl_map(function(p)
		return vim.fn.fnamemodify(p, ":.")
	end, args)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	vim.bo[buf].bufhidden = "wipe"

	local width = math.min(80, math.floor(vim.o.columns * 0.7))
	local height = math.max(5, math.min(15, #lines + 2))
	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = math.floor((vim.o.lines - height) / 2),
		col = math.floor((vim.o.columns - width) / 2),
		style = "minimal",
		border = "rounded",
		title = " Reorder Pins (dd/p to move, q/Esc to save) ",
		title_pos = "center",
	})

	local function save_and_close()
		if vim.api.nvim_buf_is_valid(buf) then
			local updated = {}
			for _, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
				if line:match("%S") then
					table.insert(updated, vim.fn.fnamemodify(line, ":p"))
				end
			end
			vim.cmd("silent! %argdelete")
			if #updated > 0 then
				vim.cmd("silent! argadd " .. table.concat(vim.tbl_map(vim.fn.fnameescape, updated), " "))
			end
			save_arglist()
		end
		if vim.api.nvim_win_is_valid(win) then
			vim.api.nvim_win_close(win, true)
		end
	end

	vim.keymap.set("n", "q", save_and_close, { buffer = buf, silent = true })
	vim.keymap.set("n", "<Esc>", save_and_close, { buffer = buf, silent = true })
end

-- vim.keymap.set("n", "<leader>e", edit_arglist, { desc = "Reorder / edit pinned files" })
vim.keymap.set("n", "<C-e>", edit_arglist, { desc = "Reorder / edit pinned files" })

vim.keymap.set("n", "<leader>a", function()
	vim.cmd("$argadd %")
	vim.cmd("argdedupe")
	save_arglist()
	vim.notify("Pinned file (" .. vim.fn.argc() .. "): " .. vim.fn.expand("%:t"))
end, { desc = "Pin current file to arglist" })

-- vim.keymap.set("n", "<C-e>", "<cmd>FzfLua args<cr>", { desc = "Open pinned files (FzfLua args)" })
vim.keymap.set("n", "<leader>1", "<cmd>1argument<cr>", { desc = "Jump to file 1" })
vim.keymap.set("n", "<leader>2", "<cmd>2argument<cr>", { desc = "Jump to file 2" })
vim.keymap.set("n", "<leader>3", "<cmd>3argument<cr>", { desc = "Jump to file 3" })
vim.keymap.set("n", "<leader>4", "<cmd>4argument<cr>", { desc = "Jump to file 4" })
vim.keymap.set("n", "<C-S-P>", "<cmd>prev<cr>", { desc = "Prev pinned file" })
vim.keymap.set("n", "<C-S-N>", "<cmd>next<cr>", { desc = "Next pinned file" })

local fzf = require("fzf-lua")
local actions = require("fzf-lua.actions")

fzf.setup({
	keymap = {
		fzf = {
			["ctrl-j"] = "down",
			["ctrl-k"] = "up",
		},
	},
	winopts = {
		preview = {
			layout = "flex",
		},
	},
	files = {
		actions = {
			["ctrl-l"] = function(selected, opts)
				actions.arg_add(selected, opts)
				save_arglist()
			end,
		},
	},
	args = {
		files_only = true,
		actions = {
			["ctrl-x"] = function(selected, opts)
				actions.arg_del(selected, opts)
				save_arglist()
			end,
		},
	},
})

