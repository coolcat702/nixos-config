-- Run a shell command in a floating window
vim.api.nvim_create_user_command("Run", function(opts)
	if #opts.fargs < 1 then
		print("Usage: :Run <command> [args...]")
		return
	end
	local buf = vim.api.nvim_create_buf(false, true)
	local width = math.floor(vim.o.columns * 0.8)
	local height = math.floor(vim.o.lines * 0.8)
	local winopts = {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((vim.o.columns - width) / 2),
		row = math.floor((vim.o.lines - height) / 2),
		style = "minimal",
		title = "| " .. opts.args .. " |",
		title_pos = "center",
		border = "rounded",
	}
	local win = vim.api.nvim_open_win(buf, true, winopts)

	vim.fn.jobstart("/usr/bin/env zsh -ic 'clear;" .. opts.args .. "'", {
		on_exit = function()
			vim.api.nvim_buf_set_keymap(buf, "n", "<any>", "", {
				noremap = true,
				silent = true,
				callback = function()
					vim.api.nvim_win_close(win, true)
				end,
			})
			print("Press any key to close the terminal")
		end,
		term = true,
	})

	vim.cmd("startinsert")
end, { nargs = "+" })

-- Run a shell command in the background
vim.api.nvim_create_user_command("RunBG", function(opts)
	local args = opts.fargs
	if #args < 1 then
		print("Usage: :RunBG <command> [args...]")
		return
	end

	if vim.fn.executable(args[1]) ~= 1 then
		vim.notify('Process "' .. args[1] .. '" is not executable', vim.log.levels.ERROR, { title = ":RunBG" })
		return
	end

	local cmd = table.concat(args, " ")

	local job_id = vim.fn.jobstart({ "/usr/bin/env", "zsh", "-ic", cmd }, {
		on_exit = function(_, code, _)
			if code == 0 then
				vim.notify(
					'Process "' .. args[1] .. '" finished successfully',
					vim.log.levels.INFO,
					{ title = ":RunBG" }
				)
			else
				vim.notify(
					'Process "' .. args[1] .. '" exited with code ' .. code,
					vim.log.levels.ERROR,
					{ title = ":RunBG" }
				)
			end
		end,
	})
	if job_id <= 0 then
		vim.notify("Failed to start process: " .. args[1], vim.log.levels.ERROR, { title = ":RunBG" })
		return
	end

	vim.notify("Started process: " .. args[1], vim.log.levels.INFO, { title = ":RubBG" })
end, {
	nargs = "*",
})

-- Files to identify different build systems
local project_command_map = {
	["Cargo.toml"] = "cargo run -q",
	["package.json"] = "deno run dev",
	["app/Main.hs"] = "cabal run",
	["build.sh"] = "./build.sh",
	["run.sh"] = "./run.sh",
}

-- Run the current project
vim.api.nvim_create_user_command("RunCode", function()
	local function file_exists(name)
		local f = io.open(name, "r")
		return f ~= nil and io.close(f)
	end

	local cwd = vim.fn.getcwd()

	for file, command in pairs(project_command_map) do
		if file_exists(cwd .. "/" .. file) then
			vim.cmd("Run " .. command)
			return
		end
	end

	vim.notify("No valid project found", vim.log.levels.ERROR, { title = ":RunCode" })
end, {
	nargs = "*",
})
