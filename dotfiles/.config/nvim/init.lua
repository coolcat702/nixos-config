require("options")
require("lazy-init")

local scan = vim.uv.fs_scandir(vim.fn.stdpath("config") .. "/lua/scripts")
while scan do
	local name, type = vim.uv.fs_scandir_next(scan)
	if not name then
		break
	end
	local mod = name:match("(.+)%.lua$") or (type == "directory" and name)
	if mod then
		pcall(require, "scripts." .. mod)
	end
end
