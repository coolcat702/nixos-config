local layout = nil

-- save the current windows
local function save_layout()
	layout = {}
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)
		local config = vim.api.nvim_win_get_config(win)
		table.insert(layout, { win = win, buf = buf, config = config })
	end
end

-- restore the saved windows
local function restore_layout()
	if not layout then
		return
	end
	local first_win = vim.api.nvim_get_current_win()
	local current_win = vim.api.nvim_get_current_win()
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if win ~= current_win then
			pcall(vim.api.nvim_win_close, win, true)
		end
	end

	for _, entry in ipairs(layout) do
		if entry.win ~= first_win then
			if vim.api.nvim_buf_is_valid(entry.buf) then
				local new_win = vim.api.nvim_open_win(entry.buf, false, entry.config)
				vim.api.nvim_set_current_win(new_win)
			end
		end
	end
	vim.api.nvim_set_current_win(first_win)
	layout = nil
end

-- toggle the current window being maximized
local function toggle()
	if layout then
		restore_layout()
	else
		save_layout()
		vim.cmd("on")
	end
end

vim.keymap.set("n", "m", toggle, { desc = "Toggle maximize" })
